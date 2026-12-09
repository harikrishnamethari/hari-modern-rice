# Modernized Arch + Hyprland Dotfiles (By-LeyzS Fork)

A modernized, keyboard-first, native-Lua **Hyprland `0.57.2`** rice built for a **Dell Inspiron 15 3520** (Intel Core i5-1235U, Intel UHD `i915`, `eDP-1` 1920x1080@120Hz @ 1.5x scale), preserving the dynamic wallpaper-derived aesthetic of the original [By-LeyzS Arch Hyprland Dotfiles](https://github.com/L3yzs/By-LeyzS-Arch-Hyprland-Dotfiles).

## Highlights
- **100% Native Hyprland Lua (`0.57.2`):** Modular architecture under `.config/hypr/modules/`.
- **Dynamic Colors (`matugen`) + Static Fallback:** Generates coordinated themes for Hyprland, Waybar, Rofi, SwayNC, Kitty, Hyprlock, and GTK3/4 with **Tokyo Night** fallback.
- **Unified Wayland Stack:** `awww` (wallpaper), `rofi` (launcher, wallpaper thumbnails, clipboard, Wi-Fi, quick settings, power menu), `hyprshutdown`, `waybar`, `swaync`, `hyprlock`, `hypridle`, `hyprsunset`, `hyprshot`, `hyprpicker`, `wiremix`.
- **Two Laptop Profiles (`SUPER + SHIFT + B`):**
  - **Aesthetic (`120 Hz`):** Smooth animations, blur, shadows, translucent Kitty, `awww` transitions.
  - **Battery (`60.01 Hz`):** Reduced blur/shadows/animations, static wallpaper, `power-saver` profile.
- **Terminal-Centered Workflow:** Kitty, Bash + Starship + Fzf + Zoxide, Neovim (minimal Lua), Yazi, Tmux, Btop, Lazygit.

## Quick Start
1. Review [PACKAGES.md](PACKAGES.md) and install the required official Arch packages.
2. Preview deployment without modifying your system:
   ```bash
   ./deploy.sh --dry-run
   ```
3. Deploy (creates timestamped backups in `~/.local/state/rice/backups/`):
   ```bash
   ./deploy.sh
   ```
4. Roll back at any time:
   ```bash
   ./rollback.sh
   ```

## Documentation
- [AUDIT.md](AUDIT.md) — Audit of upstream repository issues
- [MODERNIZATION.md](MODERNIZATION.md) — Component evaluation & architecture
- [HARDWARE.md](HARDWARE.md) — Laptop hardware reference
- [PACKAGES.md](PACKAGES.md) — Package manifest & install commands
- [KEYBINDINGS.md](KEYBINDINGS.md) — Complete shortcut reference
- [TESTING.md](TESTING.md) — Static validation & runtime checklist
- [CHANGELOG.md](CHANGELOG.md) — Upstream changes

## Attribution
Originally inspired by and modernized from [L3yzs/By-LeyzS-Arch-Hyprland-Dotfiles](https://github.com/L3yzs/By-LeyzS-Arch-Hyprland-Dotfiles).
