#!/usr/bin/env bash
set -euo pipefail

# Fuzzy file search with fd + fzf + bat preview, opening selection in nvim

SEARCH_DIR="${1:-$HOME}"
PREVIEW_CMD='cat {}'
if command -v bat >/dev/null 2>&1; then
    PREVIEW_CMD='bat --style=numbers --color=always --line-range :200 {}'
fi

if command -v fd >/dev/null 2>&1; then
    FILE=$(fd --type f --hidden --exclude .git . "$SEARCH_DIR" | fzf --preview "$PREVIEW_CMD" --height 100% --border || true)
else
    FILE=$(find "$SEARCH_DIR" -maxdepth 4 -type f 2>/dev/null | fzf --preview "$PREVIEW_CMD" --height 100% --border || true)
fi

[[ -z "$FILE" ]] && exit 0
exec "${EDITOR:-nvim}" "$FILE"
