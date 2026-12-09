#!/usr/bin/env bash
set -euo pipefail

# Audio, Microphone, Display Backlight & Keyboard Backlight OSD Handler

ACTION="${1:-}"

case "$ACTION" in
    vol-up)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
        wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+
        VOL=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d", $2 * 100}')
        notify-send -u low -h string:x-canonical-private-synchronous:osd-vol -h "int:value:${VOL}" "Volume" "${VOL}%"
        ;;
    vol-down)
        wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
        VOL=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d", $2 * 100}')
        notify-send -u low -h string:x-canonical-private-synchronous:osd-vol -h "int:value:${VOL}" "Volume" "${VOL}%"
        ;;
    vol-mute)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
        if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED; then
            notify-send -u low -h string:x-canonical-private-synchronous:osd-vol "Volume" "Muted"
        else
            VOL=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d", $2 * 100}')
            notify-send -u low -h string:x-canonical-private-synchronous:osd-vol -h "int:value:${VOL}" "Volume" "${VOL}%"
        fi
        ;;
    mic-mute)
        wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
        if wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED; then
            notify-send -u low -h string:x-canonical-private-synchronous:osd-mic "Microphone" "Muted"
        else
            notify-send -u low -h string:x-canonical-private-synchronous:osd-mic "Microphone" "Unmuted"
        fi
        ;;
    bri-up)
        brightnessctl -e4 -n2 -d intel_backlight set 5%+ >/dev/null
        PCT=$(brightnessctl -d intel_backlight -m | cut -d, -f4 | tr -d '%')
        notify-send -u low -h string:x-canonical-private-synchronous:osd-bri -h "int:value:${PCT}" "Brightness" "${PCT}%"
        ;;
    bri-down)
        brightnessctl -e4 -n2 -d intel_backlight set 5%- >/dev/null
        PCT=$(brightnessctl -d intel_backlight -m | cut -d, -f4 | tr -d '%')
        notify-send -u low -h string:x-canonical-private-synchronous:osd-bri -h "int:value:${PCT}" "Brightness" "${PCT}%"
        ;;
    kbd-cycle)
        CUR=$(brightnessctl -d dell::kbd_backlight get)
        MAX=$(brightnessctl -d dell::kbd_backlight max)
        NEXT=$(( (CUR + 1) % (MAX + 1) ))
        brightnessctl -d dell::kbd_backlight set "$NEXT" >/dev/null
        notify-send -u low -h string:x-canonical-private-synchronous:osd-kbd "Keyboard Backlight" "Level ${NEXT} / ${MAX}"
        ;;
    kbd-down)
        CUR=$(brightnessctl -d dell::kbd_backlight get)
        NEXT=$(( CUR > 0 ? CUR - 1 : 0 ))
        brightnessctl -d dell::kbd_backlight set "$NEXT" >/dev/null
        MAX=$(brightnessctl -d dell::kbd_backlight max)
        notify-send -u low -h string:x-canonical-private-synchronous:osd-kbd "Keyboard Backlight" "Level ${NEXT} / ${MAX}"
        ;;
    *)
        echo "Usage: $0 {vol-up|vol-down|vol-mute|mic-mute|bri-up|bri-down|kbd-cycle|kbd-down}" >&2
        exit 1
        ;;
esac
