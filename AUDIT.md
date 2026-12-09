# Repository Audit: By-LeyzS Arch Hyprland Dotfiles

**Target System:** Dell Inspiron 15 3520 (Intel Core i5-1235U, Intel UHD Graphics / `i915`, 8 GiB RAM, `eDP-1` 1920x1080@120Hz @ 1.5x scale)  
**Hyprland Version:** `0.57.2` (Native Lua configuration)  
**Branch:** `hari-modern-rice`

---

## 1. Repository Inventory Summary

The upstream repository (`L3yzs/By-LeyzS-Arch-Hyprland-Dotfiles`) is a personal Hyprland `.conf` rice built for a dual-monitor desktop (`DP-1` @ 270 Hz + `HDMI-A-1`) with an NVIDIA GPU, Turkish keyboard layout, and a SteelSeries Arctis Nova 5 headset.

### Key Directories & Assets
- `.config/hypr/`: Legacy `.conf` Hyprland configs (`hyprland.conf`, `configs/*.conf`), `hypridle.conf`, `hyprlock.conf`, `hyprpaper.conf`, GLSL shaders (`shaders/`), and wallpaper/lock scripts.
- `.config/waybar/`: `config.jsonc` and `style.css` (floating top bar with circular workspace pills and Pywal colors).
- `.config/wofi/`: `config` and `style.css` (dmenu/drun launcher).
- `.config/wlogout/`: `layout`, `style.css`, `style.css.bak`, and PNG icon set.
- `.config/swaync/`: `config.json`, `style.css`, custom `icons/` and `images/`.
- `.config/kitty/` & `.config/Kitty-Efeckt/`: `kitty.conf`, `invincible_theme.conf`, ASCII logo (`arch.txt`), and `rezero_death.mp3`.
- `.config/wallpapers/`: 16 static PNG wallpapers (anime, nature, architecture, abstract).
- `.config/Live Wallpapers/`: 3 MP4 video wallpapers (`akira.mp4`, `Ayanami Rei.mp4`, `sailor girl.mp4`).
- `.config/fastfetch/`, `.config/btop/`, `.config/cava/`: Terminal aesthetics configs.
- Root artifacts: `README.md`, `ss.png`, `win10bootanimation.mp4` (~22 MiB), `win11bootanimation.mp4` (~6.4 MiB).

---

## 2. Critical Findings by Category

### A. Deprecated Syntax & Version Incompatibility (Hyprland 0.57.2)
1. **Legacy `.conf` Format:** The entire Hyprland config uses legacy Hyprlang `.conf` files instead of Hyprland 0.57.2's native Lua API (`hyprland.lua`).
2. **Legacy `windowrule` & `misc` Duplication:** `general.conf` and `hyprcolors.conf` both define `decoration`, `blur`, and `shadow` blocks (causing silent overrides), and `general.conf` defines `misc` twice.
3. **Obsolete `hyprpaper.conf`:** Preloads `blue-girl.png` while `autostart.conf` launches `swww-daemon` (two wallpaper engines).
4. **Screen Shader Syntax:** `shaders/switch_shader.sh` uses `hyprctl keyword decoration:screen_shader`, while `keybinds.conf` references a non-existent `~/.config/hypr/scripts/toggle_vibrance.sh`.

### B. Hardcoded Usernames, Paths & Hardware Assumptions
| File | Hardcoded Value | Impact |
|---|---|---|
| `.config/hypr/configs/keybinds.conf` | `/home/leyzs/.config/Kitty-Efeckt/rezero_death.mp3`, `/home/leyzs/.config/hypr/scripts/wallpaper-picker2.sh`, `/home/leyzs/Ekran Görüntülerim/` | Fails for user `hari` |
| `.config/hypr/hyprlock.conf` | `/home/leyzs/.config/Hyprlock-Pfp/picture.jpg` | Profile picture fails to load |
| `.config/hypr/hyprpaper.conf` | `/home/leyzs/.config/wallpapers/blue-girl.png` | Fails to load |
| `.config/hypr/wallpaper-picker.sh` | `/home/leyzs/.config/Live Wallpapers` | Fails to find videos |
| `.config/hypr/scripts/wallpaper-picker2.sh` | `/home/leyzs/.config/Live Wallpapers` | Fails to find videos |
| `.config/hypr/scripts/back-to-static.sh` | `/home/leyzs/.config/hypr/scripts/wallpapers/set-wallpaper.shk` | Fails (hardcoded user + `.shk` typo) |
| `.config/fastfetch/config.jsonc` | `/home/leyzs/.config/Kitty-Efeckt/arch.txt` | Logo fails to load |
| `.config/wofi/style.css` | `/home/leyzs/.cache/wal/colors-waybar.css` | Pywal colors fail to load |
| `.config/wlogout/style.css` | `/home/leyzs/.cache/wal/colors-waybar.css` and `/home/leyzs/.config/wlogout/icons/*.png` | Theme and icons fail to load |
| `.config/hypr/configs/monitors.conf` | `DP-1, 1920x1080@270, 1080x0, 1` & `addreserved, 45, 0, 0, 0` | Wrong monitor (`eDP-1`), wrong refresh rate (270 Hz vs 120 Hz), wrong scale (1 vs 1.5) |
| `.config/waybar/config.jsonc` | `"output": "DP-1"` | Bar does not appear on `eDP-1` |
| `.config/hypr/wallpaper-picker*.sh` | `mpvpaper ... DP-1` & `HDMI-A-1` | Fails on `eDP-1` |
| `.config/hypr/configs/env.conf` | `LIBVA_DRIVER_NAME.nvidia` (typo `.` instead of `,`), `__GLX_VENDOR_LIBRARY_NAME.nvidia`, `NVD_BACKEND`, `__NV_PRIME_RENDER_OFFLOAD` | Broken NVIDIA env vars on an Intel UHD (`i915`) laptop |
| `.config/hypr/configs/input.conf` | `kb_layout = tr`, `kb_options = grp:win_space_toggle`, `sensitivity = -0.8`, `epic-mouse-v1` | Wrong keyboard layout (`us` needed), `Super+Space` stolen, sluggish pointer |
| `.config/waybar/config.jsonc` | `custom/headset` calling `headsetcontrol -b` every 30s | Hardware-specific (SteelSeries Arctis Nova 5) |

### C. Broken Scripts, Syntax Errors & Dead References
1. **Zero Executable Permissions:** None of the `.sh` scripts in `.config/hypr/` have `+x` permission bits (`-rw-r--r--`).
2. **Syntax Error in `wallpaper-picker.sh`:** Line 16 ends with `-->` instead of `--prompt "..."` — script crashes immediately.
3. **Typo in `back-to-static.sh`:** Calls `set-wallpaper.shk` (does not exist).
4. **Unclosed CSS Block in `swaync/style.css`:** Line 160 `.widget-mpris {` is never closed, and line 59 uses invalid `alpha(@111111, 1.0)`.
5. **Broken Keybind Targets:**
   - `Super + R` is bound twice in `keybinds.conf` (once to `set-random.sh` which doesn't exist, once to `random-wallpaper.sh`).
   - `Super + W` calls `set-wallpaper.sh` (correct), while `keybinds.conf` also references `set-random.sh` (missing) and `toggle_vibrance.sh` (missing).
   - Workspaces `6`–`0` cannot be switched to (`keybinds.conf` only binds `1`–`5`), even though `Shift + 1`–`0` moves windows to `1`–`10`.
6. **Hyprlock Color Path Mismatch:** `hyprlock.conf` sources `$HOME/.cache/wal/colors.hyprland`, whereas `hyprcolors.conf` sources `~/.cache/wal/colors-hyprland.conf`.
7. **Missing Applications Referenced:** `tilix` (Waybar CPU/MEM click), `thunar` / `nemo` (keybinds), `pavucontrol` (Waybar audio click), `zsh` (`kitty.conf` `shell /usr/bin/zsh`), `grimblast`, `swww`, `wofi`, `wlogout`, `pywal16`, `mpvpaper`, `headsetcontrol`.
8. **Leftover Backup/Save Files:** `.config/hypr/hyprland.conf.save`, `.config/hypr/configs/general.conf.save`, `.config/wlogout/style.css.bak`, duplicate `lock.sh` in both `.config/hypr/` and `.config/hypr/scripts/`.

### D. Fractional Scaling & 1280x720 Logical Viewport Issues
- At `1920x1080` with `scale = 1.5`, the logical resolution is `1280x720`.
- `waybar/config.jsonc` uses `"margin-top": -27` with `addreserved, 45, 0, 0, 0` and `50px` left/right margins — brittle and misaligned at 1.5x.
- `wlogout/style.css` sets `min-height: 450px` on buttons (over 62% of the 720px logical height!).
- `hyprlock.conf` places vertical hour/minute labels at `y = 230` and `y = 115` with `font_size = 80`, plus a `130px` avatar at `y = 160` from bottom — tightly crowded/overlapping on 720p logical height.
- `swaync/config.json` sets `control-center-margin-top: 100`, wasting vertical space on 720p.

### E. Duplicate Services, Excessive Polling & Resource Usage
1. **Duplicate Polkit Agents:** `autostart.conf` starts both `systemctl --user start hyprpolkitagent` AND `/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1`.
2. **Excessive 1-Second Polling in Waybar:** `clock` (`interval: 1`), `cpu` (`interval: 1`), `memory` (`interval: 1`), `custom/media` (`interval: 1` spawning `playerctl` every second). On an 8 GiB RAM laptop on battery, 1s subprocess spawning is wasteful.
3. **Always-On Heavy Visuals:** `blur` (`passes = 2`), `shadow` (`range = 10`), `borderangle` looping animation (`1, 60, durma, loop`), `kitty` `background_opacity 0.6` (low contrast), and `mpvpaper` without AC-power awareness.
4. **Hacky Autostart Sleep:** `exec-once = sleep 3 && waybar`.
5. **Repo Bloat:** `win10bootanimation.mp4` (22.3 MiB) and `win11bootanimation.mp4` (6.4 MiB) are unused in the desktop config.

### F. Security, Safety & Privacy Issues
1. **Unsafe `README.md` Install Command:** `find ~/.config/ -type f -exec sed -i "s/leyzs/$(whoami)/g" {} +` mutates files in-place without backups and can corrupt binary/unrelated files.
2. **Predictable `/tmp` Paths:** `kitty.conf` (`unix:/tmp/mykitty`) and wallpaper scripts (`/tmp/wall_thumb.png`) use fixed `/tmp` paths instead of `$XDG_RUNTIME_DIR` or `mktemp`.
3. **Unquoted/Unsafe Shell Patterns:** `ls "$WALL_DIR" | grep ".mp4"` breaks on filenames with spaces or special characters; `pkill -9 slurp` and `pkill mpvpaper` run even when the user cancels selection; `loginctl kill-session $XDG_SESSION_ID` / `hyprctl dispatch exit` force-terminates without confirmation.
4. **No `.gitignore`:** No protection against accidentally committing `SYSTEM_INFO.txt`, local caches, or runtime state.
5. **No `LICENSE`:** Upstream repo has no license file; attribution to `L3yzs/By-LeyzS-Arch-Hyprland-Dotfiles` must be preserved in `README.md` / `CHANGELOG.md`.
