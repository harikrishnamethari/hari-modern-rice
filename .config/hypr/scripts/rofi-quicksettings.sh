#!/usr/bin/env bash
set -euo pipefail

# Rofi Quick Settings Menu

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
SCRIPTS="$CONFIG_HOME/hypr/scripts"

CHOICE=$(printf "󰈐  Toggle Aesthetic / Battery Profile\n󰍹  Display Scale (1.0 / 1.25 / 1.5)\n󰔎  Toggle Night Light (Hyprsunset)\n󰸉  Select Wallpaper\n󰖩  Wi-Fi Manager\n󰕾  Audio Mixer (Wiremix)\n󰌌  Keybinding Reference" | rofi -dmenu -i -p "Quick Settings" || true)
[[ -z "$CHOICE" ]] && exit 0

case "$CHOICE" in
    *Profile*)
        "$SCRIPTS/profile-switch.sh" toggle
        ;;
    *Scale*)
        SCALE=$(printf "1.5\n1.25\n1.0" | rofi -dmenu -i -p "eDP-1 Scale" || true)
        [[ -z "$SCALE" ]] && exit 0
        mkdir -p "$STATE_HOME/rice"
        printf '%s\n' "$SCALE" > "$STATE_HOME/rice/scale"
        hyprctl reload >/dev/null 2>&1 || true
        notify-send -u low "Display Scale" "eDP-1 scale set to ${SCALE}x"
        ;;
    *Night*)
        "$SCRIPTS/hyprsunset-toggle.sh"
        ;;
    *Wallpaper*)
        "$SCRIPTS/wallpaper-select.sh"
        ;;
    *Wi-Fi*)
        "$SCRIPTS/rofi-wifi.sh"
        ;;
    *Audio*)
        kitty --class floating-tui --title wiremix -e wiremix
        ;;
    *Keybinding*)
        "$SCRIPTS/rofi-keybinds.sh"
        ;;
esac
