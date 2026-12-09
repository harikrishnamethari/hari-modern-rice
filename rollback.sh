#!/usr/bin/env bash
set -euo pipefail

# Rollback script for deploy.sh using the timestamped backup manifest

STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/rice"
BACKUP_ROOT="$STATE_DIR/backups"

if [[ ! -d "$BACKUP_ROOT" ]]; then
    echo "No backups found in $BACKUP_ROOT" >&2
    exit 1
fi

TARGET_BACKUP="${1:-}"
if [[ -z "$TARGET_BACKUP" ]]; then
    TARGET_BACKUP="$(find "$BACKUP_ROOT" -mindepth 1 -maxdepth 1 -type d | sort | tail -n 1)"
fi

if [[ -z "$TARGET_BACKUP" || ! -f "$TARGET_BACKUP/manifest.txt" ]]; then
    echo "Valid backup manifest not found in ${TARGET_BACKUP:-<none>}" >&2
    exit 1
fi

echo "Rolling back using manifest: $TARGET_BACKUP/manifest.txt"
read -r -p "Proceed with rollback? [y/N] " reply
if [[ ! "$reply" =~ ^[Yy]$ ]]; then
    echo "Aborted."
    exit 0
fi

while IFS='|' read -r action dst src_bak; do
    [[ -z "$action" ]] && continue
    case "$action" in
        REMOVE)
            if [[ -L "$dst" ]]; then
                rm "$dst"
                echo "[REMOVED] $dst"
            fi
            ;;
        RESTORE)
            [[ -L "$dst" ]] && rm "$dst"
            if [[ -e "$src_bak" ]]; then
                mv "$src_bak" "$dst"
                echo "[RESTORED] $src_bak -> $dst"
            fi
            ;;
        SYMLINK)
            [[ -L "$dst" ]] && rm "$dst"
            if [[ -n "$src_bak" ]]; then
                ln -s "$src_bak" "$dst"
                echo "[RELINKED] $dst -> $src_bak"
            fi
            ;;
    esac
done < "$TARGET_BACKUP/manifest.txt"

echo "Rollback complete."
