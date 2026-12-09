#!/usr/bin/env bash
set -euo pipefail

# Rofi Power Menu with explicit confirmation and graceful hyprshutdown

CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
THEME="$CONFIG_HOME/rofi/power.rasi"

confirm_action() {
    local action="$1"
    local ans
    ans=$(printf "No\nYes" | rofi -dmenu -i -p "Confirm $action?" -theme "$THEME" || true)
    [[ "$ans" == "Yes" ]]
}

CHOICE=$(printf "󰌾  Lock\n󰤄  Suspend\n󰍃  Logout\n󰜉  Reboot\n⏻  Shutdown" | rofi -dmenu -i -p "Power" -theme "$THEME" || true)
[[ -z "$CHOICE" ]] && exit 0

case "$CHOICE" in
    *Lock)
        pidof hyprlock || hyprlock
        ;;
    *Suspend)
        loginctl lock-session
        systemctl suspend
        ;;
    *Logout)
        if confirm_action "Logout"; then
            if command -v hyprshutdown >/dev/null 2>&1; then
                hyprshutdown
            else
                hyprctl dispatch exit
            fi
        fi
        ;;
    *Reboot)
        if confirm_action "Reboot"; then
            if command -v hyprshutdown >/dev/null 2>&1; then
                hyprshutdown -t "Rebooting..." --post-cmd "systemctl reboot"
            else
                systemctl reboot
            fi
        fi
        ;;
    *Shutdown)
        if confirm_action "Shutdown"; then
            if command -v hyprshutdown >/dev/null 2>&1; then
                hyprshutdown -t "Shutting down..." --post-cmd "systemctl poweroff"
            else
                systemctl poweroff
            fi
        fi
        ;;
esac
