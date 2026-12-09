#!/usr/bin/env bash
set -euo pipefail

# Random static wallpaper selector

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
WALL_DIR="$CONFIG_HOME/wallpapers"
SCRIPTS_DIR="$CONFIG_HOME/hypr/scripts"

SELECTED=$(find "$WALL_DIR" -maxdepth 1 -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \) -print0 | shuf -z -n 1 | tr -d '\0' || true)

if [[ -z "$SELECTED" || ! -f "$SELECTED" ]]; then
    notify-send -u low "Wallpaper" "No wallpapers found in $WALL_DIR"
    exit 1
fi

"$SCRIPTS_DIR/theme-apply.sh" "$SELECTED"
notify-send -u low -i "$SELECTED" "Random Wallpaper" "$(basename "$SELECTED")"
