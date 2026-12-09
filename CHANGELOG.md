# Changelog (From Upstream `L3yzs/By-LeyzS-Arch-Hyprland-Dotfiles`)

## Modernized (`hari-modern-rice`)
- **Hyprland:** Migrated all legacy `.conf` files to native Hyprland `0.57.2` Lua (`hyprland.lua` + `modules/*.lua`).
- **Hardware & Paths:** Replaced hardcoded `/home/leyzs/`, `DP-1 @ 270Hz`, NVIDIA env vars, Turkish layout (`tr`), and SteelSeries headset polling with XDG paths, `eDP-1` (`1920x1080@120Hz` @ `1.5x` scale) + external fallback, `i915`/`iHD`, US layout, and Elan touchpad tuning.
- **Wallpaper & Colors:** Replaced `swww` + `hyprpaper` with `awww` (and AC-gated optional `mpvpaper`); replaced `pywal16` with `matugen` + Tokyo Night fallback.
- **Menus & Bar:** Replaced `wofi` + `wlogout` with native Wayland `rofi` + `hyprshutdown` (with confirmation); modernized `waybar` and `swaync` for `1280x720` logical viewport; fixed CSS syntax errors.
- **Laptop & Productivity:** Added Aesthetic/Battery profile switcher, dynamic `BAT*` threshold watcher (`20%`/`10%`/`5%`), `osd-notify.sh`, `hyprsunset`, `hyprshot`, `wiremix`, `neovim`, `yazi`, `tmux`, `starship`, `bashrc.rice`, `deploy.sh`, and `rollback.sh`.
- **Cleanup:** Removed `.save`/`.bak` files, unused boot animation `.mp4` files, duplicate polkit/lock scripts, and added privacy-conscious `.gitignore`.
