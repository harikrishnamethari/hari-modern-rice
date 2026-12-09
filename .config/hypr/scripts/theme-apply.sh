#!/usr/bin/env bash
set -euo pipefail

# Apply wallpaper via awww and generate Matugen dynamic colors atomically

IMG="${1:-}"
if [[ -z "$IMG" || ! -f "$IMG" ]]; then
    echo "Usage: $0 <image-path>" >&2
    exit 1
fi

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

RICE_CACHE="$CACHE_HOME/rice"
RICE_STATE="$STATE_HOME/rice"
mkdir -p "$RICE_CACHE" "$RICE_STATE"

PROFILE="aesthetic"
if [[ -f "$RICE_STATE/profile" ]]; then
    PROFILE="$(tr -d '[:space:]' < "$RICE_STATE/profile")"
fi

# Ensure single static wallpaper engine (stop optional mpvpaper if switching to static)
if [[ "${KEEP_LIVE_WALLPAPER:-0}" != "1" ]]; then
    pkill -x mpvpaper 2>/dev/null || true
fi

# Ensure awww-daemon is running
if ! pgrep -x awww-daemon >/dev/null 2>&1; then
    awww-daemon >/dev/null 2>&1 &
    sleep 0.3
fi

# Set wallpaper with profile-aware transition
if [[ "$PROFILE" == "battery" ]]; then
    awww img "$IMG" --transition-type none
else
    awww img "$IMG" \
        --transition-type grow \
        --transition-pos center \
        --transition-duration 0.7 \
        --transition-fps 120 \
        --transition-step 90
fi

# Persist current wallpaper path and symlink/copy for Hyprlock
printf '%s\n' "$IMG" > "$RICE_STATE/wallpaper"
ln -sf "$IMG" "$RICE_CACHE/current_wallpaper"

# Generate Matugen color palette
if command -v matugen >/dev/null 2>&1; then
    matugen image "$IMG" -c "$CONFIG_HOME/matugen/config.toml" >/dev/null 2>&1 || true
fi

# Reload affected applications cleanly
if command -v swaync-client >/dev/null 2>&1; then
    swaync-client -R >/dev/null 2>&1 || true
    swaync-client -rs >/dev/null 2>&1 || true
fi

pkill -SIGUSR1 kitty 2>/dev/null || true
pkill -SIGUSR2 waybar 2>/dev/null || true

if command -v hyprctl >/dev/null 2>&1; then
    hyprctl reload >/dev/null 2>&1 || true
fi
