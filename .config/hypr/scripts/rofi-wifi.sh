#!/usr/bin/env bash
set -euo pipefail

# Dynamic Wi-Fi Selector via nmcli + Rofi (falls back to nmtui)

WIFI_IF=$(nmcli -t -f DEVICE,TYPE device status | awk -F: '$2=="wifi"{print $1; exit}')
if [[ -z "$WIFI_IF" ]]; then
    kitty --class floating-tui --title nmtui -e nmtui
    exit 0
fi

nmcli device wifi rescan ifname "$WIFI_IF" >/dev/null 2>&1 || true

LIST=$(nmcli -t -f IN-USE,SSID,SIGNAL,SECURITY device wifi list ifname "$WIFI_IF" | awk -F: '
    $2 != "" {
        icon = ($1 == "*") ? "󰖩 " : "  ";
        printf "%s%s (%s%% %s)\n", icon, $2, $3, $4
    }' | awk '!seen[$0]++')

CHOICE=$(printf "%s\n󰒓  Open nmtui\n" "$LIST" | rofi -dmenu -i -p "Wi-Fi ($WIFI_IF)" || true)
[[ -z "$CHOICE" ]] && exit 0

if [[ "$CHOICE" == *"Open nmtui"* ]]; then
    kitty --class floating-tui --title nmtui -e nmtui
    exit 0
fi

SSID=$(printf '%s' "$CHOICE" | sed -E 's/^(󰖩 |  )//; s/ \([0-9]+%.*\)$//')
if nmcli connection show "$SSID" >/dev/null 2>&1; then
    nmcli connection up "$SSID"
    notify-send -u low "Wi-Fi" "Connected to $SSID"
else
    PASS=$(rofi -dmenu -password -p "Password for $SSID" || true)
    [[ -z "$PASS" ]] && exit 0
    if nmcli device wifi connect "$SSID" password "$PASS" ifname "$WIFI_IF"; then
        notify-send -u low "Wi-Fi" "Connected to $SSID"
    else
        notify-send -u critical "Wi-Fi" "Failed to connect to $SSID"
    fi
fi
