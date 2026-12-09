#!/usr/bin/env bash
set -euo pipefail

# Toggle eDP-1 refresh rate between 120.00Hz and 60.01Hz while preserving scale

STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
SCALE="1.5"
if [[ -f "$STATE_HOME/rice/scale" ]]; then
    SCALE="$(tr -d '[:space:]' < "$STATE_HOME/rice/scale")"
fi

CURRENT_HZ=$(hyprctl monitors -j | jq -r '.[] | select(.name=="eDP-1") | .refreshRate | floor')

if [[ "${CURRENT_HZ:-120}" -gt 90 ]]; then
    TARGET="60.01"
else
    TARGET="120.00"
fi

hyprctl keyword monitor "eDP-1,1920x1080@${TARGET},0x0,${SCALE}" >/dev/null
notify-send -u low -h string:x-canonical-private-synchronous:rice-refresh "Display Refresh Rate" "eDP-1 set to ${TARGET} Hz"
