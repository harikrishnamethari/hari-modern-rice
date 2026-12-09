#!/usr/bin/env bash
set -euo pipefail

# Rofi Clipboard History (cliphist + wl-copy)

CHOICE=$(cliphist list | rofi -dmenu -i -p "Clipboard" || true)
[[ -z "$CHOICE" ]] && exit 0

printf '%s\n' "$CHOICE" | cliphist decode | wl-copy
