#!/usr/bin/env bash
set -euo pipefail

# Persistent Scratchpad Terminal (special:scratchpad)

if ! hyprctl clients -j | jq -e '.[] | select(.workspace.name == "special:scratchpad")' >/dev/null 2>&1; then
    hyprctl dispatch exec "[workspace special:scratchpad silent] kitty --title scratchpad"
    sleep 0.2
fi

hyprctl dispatch togglespecialworkspace scratchpad
