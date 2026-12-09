#!/usr/bin/env bash
set -euo pipefail

# Rofi thumbnail-based static wallpaper selector

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
WALL_DIR="$CONFIG_HOME/wallpapers"
SCRIPTS_DIR="$CONFIG_HOME/hypr/scripts"

if [[ ! -d "$WALL_DIR" ]]; then
    notify-send -u low "Wallpaper" "Directory not found: $WALL_DIR"
    exit 1
fi

entries=""
while IFS= read -r -d '' file; do
    name="$(basename "$file")"
    entries+="${name}\0icon\x1f${file}\n"
done < <(find "$WALL_DIR" -maxdepth 1 -type f \( -iname "*.png" -o -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.webp" \) -print0 | sort -z)

if [[ -z "$entries" ]]; then
    notify-send -u low "Wallpaper" "No wallpapers found in $WALL_DIR"
    exit 1
fi

CHOICE=$(printf '%b' "$entries" | rofi -dmenu -i -show-icons \
    -p "Wallpaper" \
    -theme "$CONFIG_HOME/rofi/wallpaper.rasi" || true)

[[ -z "$CHOICE" ]] && exit 0

SELECTED="$WALL_DIR/$CHOICE"
if [[ -f "$SELECTED" ]]; then
    "$SCRIPTS_DIR/theme-apply.sh" "$SELECTED"
    notify-send -u low -i "$SELECTED" "Wallpaper Updated" "$CHOICE"
fi
