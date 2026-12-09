# Validation & Runtime Testing Checklist

## 1. Static Validation Results (Verified in Repository)
- **Bash Syntax (`bash -n`):** Passed on `deploy.sh`, `rollback.sh`, `.config/bash/bashrc.rice`, and all 19 scripts in `.config/hypr/scripts/*.sh`.
- **Lua Syntax (`luac -p`):** Passed on all `.lua` files in `.config/hypr/` and `.config/nvim/`.
- **JSON / JSONC Parsing (`python3 json`):** Passed on `.config/swaync/config.json`, `.config/waybar/config.jsonc`, and `.config/fastfetch/config.jsonc`.
- **TOML Parsing (`python3 tomllib`):** Passed on `.config/matugen/config.toml`, `.config/starship.toml`, and `.config/yazi/yazi.toml`.
- **Symlinks & Permissions:** Zero broken symlinks; all executable scripts have `0755` permissions.
- **Deployment Dry-Run (`./deploy.sh --dry-run`):** Passed; correctly detected missing packages (`waybar`, `rofi`, `swaync`, `awww`, `matugen`, `hyprlock`, `hypridle`, `hyprshot`, `cliphist`) and existing `~/.config/{hypr,kitty,nvim,gtk-3.0,gtk-4.0}` directories to back up.
- **ShellCheck:** Not installed on system (skipped).
- **Hyprland Runtime / Application Configs:** Not yet tested live (pending package installation and explicit deployment approval).

---

## 2. Manual Runtime Testing Checklist (Post-Deployment)
- [ ] **Terminal launch & exit:** `SUPER + Return` opens Kitty; `exit` closes cleanly.
- [ ] **Application launcher:** `SUPER + D` opens Rofi (`drun`) and launches apps.
- [ ] **Window focus & movement:** `SUPER + H/J/K/L` focuses; `SUPER + SHIFT + H/J/K/L` moves; `SUPER + R` enters resize submap and `Esc` exits.
- [ ] **Workspaces:** `SUPER + 1..0` switches; `SUPER + SHIFT + 1..0` moves windows; `SUPER + Tab` cycles.
- [ ] **Scratchpad:** `SUPER + Space` spawns and toggles persistent Kitty scratchpad.
- [ ] **Wallpaper transitions:** `SUPER + W` shows Rofi thumbnail grid and transitions via `awww`.
- [ ] **Dynamic color generation:** `matugen` updates Hyprland borders, Waybar, Rofi, SwayNC, Kitty, and Hyprlock.
- [ ] **Status bar:** Waybar renders cleanly at `1280x720` logical viewport (`1.5x` scale) with zero clipping.
- [ ] **Notifications:** `SUPER + A` toggles SwayNC; `notify-send` displays styled alerts.
- [ ] **Clipboard history:** `SUPER + C` lists and pastes `cliphist` entries.
- [ ] **Screenshots:** `Print` (region) and `SHIFT + Print` (full-screen) save to `~/Pictures/Screenshots/`.
- [ ] **Audio:** `XF86Audio*` keys and `SUPER + M` (`wiremix`) control `@DEFAULT_AUDIO_SINK@` / `@DEFAULT_AUDIO_SOURCE@` with OSD notifications.
- [ ] **Brightness & Keyboard Backlight:** `XF86MonBrightness*` (`intel_backlight`) and `SUPER + F2` (`dell::kbd_backlight`) adjust levels with OSD notifications.
- [ ] **Touchpad gestures:** Natural scroll, tap-to-click, disable-while-typing, and 3-finger horizontal workspace swipe work.
- [ ] **Lock & unlock:** `SUPER + CTRL + L` launches Hyprlock and unlocks cleanly before enabling automatic suspend.
- [ ] **Suspend & resume:** `systemctl suspend` locks before sleep and restores display on wake.
- [ ] **Power profile switching:** `SUPER + SHIFT + B` toggles Aesthetic (`120Hz`) <-> Battery (`60.01Hz`) and persists across `SUPER + SHIFT + R` reload.
- [ ] **External display fallback:** Connecting an external monitor auto-configures it without breaking `eDP-1`.
- [ ] **Configuration reload:** `SUPER + SHIFT + R` reloads Hyprland Lua config with zero errors.
- [ ] **Duplicate daemon check:** `pgrep -a "awww|waybar|swaync|hypridle|polkit"` shows exactly one instance of each.
