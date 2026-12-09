#!/usr/bin/env bash
set -euo pipefail

# Optional live video wallpaper selector (AUR mpvpaper, AC-power aware)

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
LIVE_DIR="$CONFIG_HOME/Live Wallpapers"
SCRIPTS_DIR="$CONFIG_HOME/hypr/scripts"

if ! command -v mpvpaper >/dev/null 2>&1; then
    notify-send -u normal "Live Wallpaper" "mpvpaper is not installed (optional AUR package)."
    exit 1
fi

# Check AC power status dynamically via sysfs
on_ac=0
for ac in /sys/class/power_supply/*/online; do
    if [[ -r "$ac" ]] && [[ "$(cat "$ac")" == "1" ]]; then
        on_ac=1
        break
    fi
done

if [[ "$on_ac" -eq 0 ]]; then
    notify-send -u normal "Live Wallpaper Blocked" "Laptop is on battery power. Plug in AC to enable video wallpapers."
    exit 0
fi

CHOICE=$(find "$LIVE_DIR" -maxdepth 1 -type f -iname "*.mp4" -printf "%f\n" | sort | rofi -dmenu -i -p "Live Wallpaper" || true)
[[ -z "$CHOICE" ]] && exit 0

VIDEO_PATH="$LIVE_DIR/$CHOICE"
[[ ! -f "$VIDEO_PATH" ]] && exit 1

TMP_THUMB="$(mktemp --suffix=.png)"
trap 'rm -f "$TMP_THUMB"' EXIT

if command -v ffmpeg >/dev/null 2>&1; then
    ffmpeg -y -i "$VIDEO_PATH" -vframes 1 -f image2 -update 1 "$TMP_THUMB" >/dev/null 2>&1 || true
    if [[ -s "$TMP_THUMB" ]]; then
        KEEP_LIVE_WALLPAPER=1 "$SCRIPTS_DIR/theme-apply.sh" "$TMP_THUMB"
    fi
fi

pkill -x mpvpaper 2>/dev/null || true

# Dynamically target all connected monitors instead of hardcoding DP-1
while IFS= read -r mon; do
    [[ -z "$mon" ]] && continue
    mpvpaper -o "--loop --hwdec=auto-safe --no-audio" "$mon" "$VIDEO_PATH" >/dev/null 2>&1 &
done < <(hyprctl monitors -j | jq -r '.[].name')

notify-send -u low "Live Wallpaper" "Playing $CHOICE"
