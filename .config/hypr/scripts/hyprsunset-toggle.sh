#!/usr/bin/env bash
set -euo pipefail

# Toggle Hyprsunset blue-light filter (4200K)

if pgrep -x hyprsunset >/dev/null 2>&1; then
    pkill -x hyprsunset
    notify-send -u low -h string:x-canonical-private-synchronous:rice-night "Night Light" "Disabled"
else
    hyprsunset -t 4200 >/dev/null 2>&1 &
    notify-send -u low -h string:x-canonical-private-synchronous:rice-night "Night Light" "Enabled (4200K)"
fi
