#!/usr/bin/env bash
set -euo pipefail

# Restore persisted wallpaper on session start (with Tokyo Night default fallback)

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
WALL_STATE="$STATE_HOME/rice/wallpaper"
DEFAULT_WALL="$CONFIG_HOME/wallpapers/blue-girl.png"
SCRIPTS_DIR="$CONFIG_HOME/hypr/scripts"

TARGET=""
if [[ -f "$WALL_STATE" ]]; then
    CANDIDATE="$(tr -d '\n' < "$WALL_STATE")"
    [[ -f "$CANDIDATE" ]] && TARGET="$CANDIDATE"
fi

if [[ -z "$TARGET" && -f "$DEFAULT_WALL" ]]; then
    TARGET="$DEFAULT_WALL"
fi

if [[ -n "$TARGET" ]]; then
    "$SCRIPTS_DIR/theme-apply.sh" "$TARGET"
fi
