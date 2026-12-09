#!/usr/bin/env bash
set -euo pipefail

STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
PROFILE_FILE="$STATE_HOME/rice/profile"

PROFILE="aesthetic"
if [[ -f "$PROFILE_FILE" ]]; then
    PROFILE="$(tr -d '[:space:]' < "$PROFILE_FILE")"
fi

if [[ "$PROFILE" == "battery" ]]; then
    echo '{"text":"󰌪 60Hz","tooltip":"Profile: Battery (60.01Hz) — Click to switch","class":"battery"}'
else
    echo '{"text":"󰀻 120Hz","tooltip":"Profile: Aesthetic (120Hz) — Click to switch","class":"aesthetic"}'
fi
