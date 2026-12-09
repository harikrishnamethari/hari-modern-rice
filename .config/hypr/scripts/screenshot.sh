#!/usr/bin/env bash
set -euo pipefail

# Screenshot wrapper using Hyprshot (region or output)

MODE="${1:-region}"
PIC_DIR="${XDG_PICTURES_DIR:-$HOME/Pictures}/Screenshots"
mkdir -p "$PIC_DIR"

case "$MODE" in
    region|output|window)
        hyprshot -m "$MODE" -o "$PIC_DIR"
        ;;
    *)
        echo "Usage: $0 {region|output|window}" >&2
        exit 1
        ;;
esac
