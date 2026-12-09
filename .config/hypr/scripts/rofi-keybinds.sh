#!/usr/bin/env bash
set -euo pipefail

# Searchable Keybinding Cheat-Sheet parsed directly from modules/keybinds.lua

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
KEYBINDS_LUA="$CONFIG_HOME/hypr/modules/keybinds.lua"

if [[ ! -f "$KEYBINDS_LUA" ]]; then
    notify-send -u low "Keybindings" "Missing $KEYBINDS_LUA"
    exit 1
fi

awk '
    match($0, /reg\("([^"]+)",[[:space:]]*(.*),[[:space:]]*"([^"]+)"/, m) {
        combo = m[2]
        gsub(/mainMod \.\. " \+ "/, "SUPER + ", combo)
        gsub(/"/, "", combo)
        printf "[%-11s] %-24s -> %s\n", m[1], combo, m[3]
    }
    match($0, /table\.insert\(bindings,[[:space:]]*\{[[:space:]]*category = "([^"]+)",[[:space:]]*combo = ([^,]+),[[:space:]]*desc = "([^"]+)"/, m) {
        combo = m[2]
        gsub(/mainMod \.\. " \+ "/, "SUPER + ", combo)
        gsub(/"/, "", combo)
        printf "[%-11s] %-24s -> %s\n", m[1], combo, m[3]
    }
' "$KEYBINDS_LUA" | rofi -dmenu -i -p "Keybindings" >/dev/null || true
