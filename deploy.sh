#!/usr/bin/env bash
set -euo pipefail

# Safe, idempotent dotfiles deployment script with backup, conflict detection, and rollback manifest

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$REPO_DIR/.config"
CONFIG_DST="${XDG_CONFIG_HOME:-$HOME/.config}"
STATE_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/rice"
BACKUP_ROOT="$STATE_DIR/backups"

DRY_RUN=0
AUTO_YES=0
COMPONENTS=()

ALL_COMPONENTS=(
    hypr waybar rofi swaync matugen kitty bash starship.toml tmux nvim yazi fastfetch btop cava wallpapers Hyprlock-Pfp Kitty-Efeckt gtk-3.0 gtk-4.0
)

usage() {
    cat <<EOF
Usage: $0 [OPTIONS]

Options:
  --dry-run              Preview all actions without modifying any files
  --component <name>     Deploy only the specified component (repeatable)
  --yes                  Skip interactive confirmation prompt
  --list                 List available components
  -h, --help             Show this help
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dry-run) DRY_RUN=1; shift ;;
        --yes) AUTO_YES=1; shift ;;
        --component)
            [[ $# -lt 2 ]] && { echo "Missing value for --component" >&2; exit 1; }
            COMPONENTS+=("$2"); shift 2 ;;
        --list)
            printf '%s\n' "${ALL_COMPONENTS[@]}"
            exit 0 ;;
        -h|--help) usage; exit 0 ;;
        *) echo "Unknown option: $1" >&2; usage; exit 1 ;;
    esac
done

if [[ ${#COMPONENTS[@]} -eq 0 ]]; then
    COMPONENTS=("${ALL_COMPONENTS[@]}")
fi

echo "==> Dependency check"
REQUIRED_CMDS=(hyprland kitty waybar rofi swaync awww matugen hyprlock hypridle hyprshot hyprpicker cliphist wpctl brightnessctl nmcli jq)
MISSING=()
for cmd in "${REQUIRED_CMDS[@]}"; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        MISSING+=("$cmd")
    fi
done
if [[ ${#MISSING[@]} -gt 0 ]]; then
    echo "WARNING: Missing recommended executables: ${MISSING[*]}"
    echo "         Install packages from PACKAGES.md before running Hyprland."
else
    echo "All core executables present."
fi

TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
BACKUP_DIR="$BACKUP_ROOT/$TIMESTAMP"
MANIFEST="$BACKUP_DIR/manifest.txt"

if [[ $DRY_RUN -eq 0 && $AUTO_YES -eq 0 ]]; then
    echo ""
    echo "This will deploy ${#COMPONENTS[@]} component(s) into $CONFIG_DST"
    echo "Any existing targets will be backed up to $BACKUP_DIR"
    read -r -p "Proceed? [y/N] " reply
    if [[ ! "$reply" =~ ^[Yy]$ ]]; then
        echo "Aborted."
        exit 0
    fi
fi

if [[ $DRY_RUN -eq 0 ]]; then
    mkdir -p "$CONFIG_DST" "$BACKUP_DIR"
    : > "$MANIFEST"
fi

deploy_component() {
    local comp="$1"
    local src="$CONFIG_SRC/$comp"
    local dst="$CONFIG_DST/$comp"

    if [[ ! -e "$src" ]]; then
        echo "[SKIP] $comp (not found in $CONFIG_SRC)"
        return 0
    fi

    # Symlink safety: check if destination is already the exact symlink we want
    if [[ -L "$dst" ]]; then
        local current_target
        current_target="$(readlink -f "$dst" || true)"
        if [[ "$current_target" == "$(readlink -f "$src")" ]]; then
            echo "[OK]   $comp (already linked)"
            return 0
        fi
        # Ensure we do not follow symlinks outside CONFIG_DST
        echo "[LINK] $comp: replacing existing symlink ($dst -> $current_target)"
        if [[ $DRY_RUN -eq 0 ]]; then
            printf 'SYMLINK|%s|%s\n' "$dst" "$current_target" >> "$MANIFEST"
            rm "$dst"
            ln -s "$src" "$dst"
        fi
        return 0
    fi

    if [[ -e "$dst" ]]; then
        echo "[BACK] $comp: backing up existing $dst -> $BACKUP_DIR/$comp"
        if [[ $DRY_RUN -eq 0 ]]; then
            mv "$dst" "$BACKUP_DIR/$comp"
            printf 'RESTORE|%s|%s\n' "$dst" "$BACKUP_DIR/$comp" >> "$MANIFEST"
        fi
    else
        if [[ $DRY_RUN -eq 0 ]]; then
            printf 'REMOVE|%s|\n' "$dst" >> "$MANIFEST"
        fi
    fi

    echo "[LINK] $dst -> $src"
    if [[ $DRY_RUN -eq 0 ]]; then
        ln -s "$src" "$dst"
    fi
}

for comp in "${COMPONENTS[@]}"; do
    deploy_component "$comp"
done

# Optional non-invasive Bash hook notice
BASHRC_RICE="$CONFIG_DST/bash/bashrc.rice"
echo ""
if [[ $DRY_RUN -eq 1 ]]; then
    echo "Dry-run complete. No files were modified."
else
    echo "Deployment complete. Backup & rollback manifest: $BACKUP_DIR"
    echo "To enable Bash enhancements, add this line to ~/.bashrc if desired:"
    echo "  [[ -f \"$BASHRC_RICE\" ]] && source \"$BASHRC_RICE\""
fi
