#!/usr/bin/env bash
set -euo pipefail

# Switch between Aesthetic (120Hz) and Battery (60.01Hz) profiles

STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
RICE_STATE="$STATE_HOME/rice"
PROFILE_FILE="$RICE_STATE/profile"
mkdir -p "$RICE_STATE"

CURRENT="aesthetic"
if [[ -f "$PROFILE_FILE" ]]; then
    CURRENT="$(tr -d '[:space:]' < "$PROFILE_FILE")"
fi

ACTION="${1:-toggle}"
case "$ACTION" in
    toggle)
        if [[ "$CURRENT" == "aesthetic" ]]; then
            NEXT="battery"
        else
            NEXT="aesthetic"
        fi
        ;;
    aesthetic|battery)
        NEXT="$ACTION"
        ;;
    *)
        echo "Usage: $0 [toggle|aesthetic|battery]" >&2
        exit 1
        ;;
esac

printf '%s\n' "$NEXT" > "$PROFILE_FILE"

if [[ "$NEXT" == "battery" ]]; then
    pkill -x mpvpaper 2>/dev/null || true
    command -v powerprofilesctl >/dev/null 2>&1 && powerprofilesctl set power-saver 2>/dev/null || true
    kitty @ --to unix:@kitty set-background-opacity 0.96 2>/dev/null || true
    notify-send -u low -h string:x-canonical-private-synchronous:rice-profile "Battery Profile" "60Hz, reduced effects, power-saver"
else
    command -v powerprofilesctl >/dev/null 2>&1 && powerprofilesctl set balanced 2>/dev/null || true
    kitty @ --to unix:@kitty set-background-opacity 0.88 2>/dev/null || true
    notify-send -u low -h string:x-canonical-private-synchronous:rice-profile "Aesthetic Profile" "120Hz, blur, shadows & animations"
fi

# Reload Hyprland so monitors.lua, appearance.lua, and animations.lua apply the new profile
if command -v hyprctl >/dev/null 2>&1; then
    hyprctl reload >/dev/null 2>&1 || true
fi

pkill -RTMIN+8 waybar 2>/dev/null || true
