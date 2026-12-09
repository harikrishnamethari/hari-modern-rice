#!/usr/bin/env bash
set -euo pipefail

# Dynamic battery threshold notifier (20%, 10%, 5%) — never assumes BAT0, never auto-shuts down

RUNTIME_DIR="${XDG_RUNTIME_DIR:-/tmp}"
STATE_FILE="$RUNTIME_DIR/rice-battery-alerted"

# Prevent duplicate watcher instances
LOCK_FILE="$RUNTIME_DIR/rice-battery-watch.lock"
exec 9>"$LOCK_FILE"
if ! flock -n 9; then
    exit 0
fi

find_battery() {
    for dev in /sys/class/power_supply/BAT*; do
        if [[ -d "$dev" && -r "$dev/capacity" && -r "$dev/status" ]]; then
            echo "$dev"
            return 0
        fi
    done
    return 1
}

while true; do
    if BAT_PATH="$(find_battery)"; then
        CAP="$(cat "$BAT_PATH/capacity")"
        STATUS="$(cat "$BAT_PATH/status")"
        LAST_ALERT="$(cat "$STATE_FILE" 2>/dev/null || echo 100)"

        if [[ "$STATUS" == "Charging" || "$STATUS" == "Full" ]]; then
            echo "100" > "$STATE_FILE"
        elif [[ "$STATUS" == "Discharging" ]]; then
            if (( CAP <= 5 && LAST_ALERT > 5 )); then
                notify-send -u critical "Battery Critical (${CAP}%)" "Plug in charger immediately."
                echo "5" > "$STATE_FILE"
            elif (( CAP <= 10 && LAST_ALERT > 10 )); then
                notify-send -u critical "Battery Very Low (${CAP}%)" "Consider plugging in your charger."
                echo "10" > "$STATE_FILE"
            elif (( CAP <= 20 && LAST_ALERT > 20 )); then
                notify-send -u normal "Battery Low (${CAP}%)" "20% battery remaining."
                echo "20" > "$STATE_FILE"
            fi
        fi
    fi
    sleep 45
done
