# Modernization Plan & Component Evaluation

This document evaluates every component of the original By-LeyzS rice against modern, maintained, official Arch Linux packages and Hyprland `0.57.2` capabilities, tailored for a Dell Inspiron 15 3520 (`i5-1235U`, `i915`, 8 GiB RAM, `eDP-1` 1920x1080@120Hz @ 1.5x scale).

---

## 1. Compositor Configuration: Legacy `.conf` → Native Hyprland Lua (`0.57.2`)

- **Decision:** Migrate 100% of Hyprland configuration to native Lua (`hyprland.lua` + `modules/*.lua`), verified against `/usr/share/hypr/hyprland.lua` and `/usr/share/hypr/stubs/hl.meta.lua`.
- **Benefits:**
  - Eliminates duplicate sections (`decoration`, `misc`) and brittle `source =` chains.
  - Enables programmatic keybind tables (auto-generating `KEYBINDINGS.md` and the Rofi searchable cheat-sheet), loops for workspaces `1`–`10`, reusable helpers, and clean separation of Aesthetic vs. Battery profiles.
  - Native `hl.on(...)` event hooks and `hl.gesture(...)` replace external daemons.
- **Migration Complexity:** Medium (one-time rewrite, zero runtime overhead).

---

## 2. Wallpaper Engine: `swww` + `hyprpaper` → `awww` (with optional `mpvpaper`)

- **Availability:** `awww` is in the official Arch **`extra`** repository (officially replaces `swww`). `mpvpaper` is **AUR-only** (`mpvpaper`).
- **Decision:** Replace both `swww` and `hyprpaper` with **`awww`** (`awww-daemon` + `awww img`) as the single static/animated-transition wallpaper engine. Keep `mpvpaper` strictly **optional** and **AC-power-gated** (disabled on battery).
- **Benefits:** Actively maintained successor to `swww` with identical smooth transition aesthetics (`fade`, `grow`, `wipe`) capped at `120` fps (matching `eDP-1`) in Aesthetic mode and `none`/minimal in Battery mode. Removes duplicate `hyprpaper` engine.
- **Resource Consumption:** Low (~15–25 MiB RAM for `awww-daemon`, idle when not transitioning).

---

## 3. Dynamic Color Engine: `pywal16` → `matugen` (with Tokyo Night Fallback)

- **Availability:** `matugen` is in the official Arch **`extra`** repository (compiled Rust binary, no Python runtime needed for color generation).
- **Decision:** Replace `pywal16` with **`matugen`**, paired with a static **Tokyo Night** fallback theme so the desktop never breaks if no wallpaper has been cached yet.
- **Benefits:**
  - Template-driven: cleanly generates separate color files for Hyprland (`themes/colors.lua`), Waybar (`colors-matugen.css`), Rofi (`colors.rasi`), SwayNC (`colors.css`), Kitty (`colors-matugen.conf`), Hyprlock (`colors.conf`), and GTK3/GTK4 without overwriting hand-written configs.
  - Produces Material You tonal palettes with reliable foreground/background contrast ratios (fixing Pywal's occasional unreadable low-contrast pairs).
  - Atomic writes (`mktemp` + `mv`) and targeted reloads (Waybar CSS, SwayNC `swaync-client -rs`, Kitty `SIGUSR1`, Hyprland `hyprctl reload` only when needed).
- **Migration Complexity:** Low-Medium (one-time template authoring).

---

## 4. Launcher & Unified Menus: `wofi` + `wlogout` → `rofi` (Native Wayland) + `hyprshutdown`

- **Availability:** `rofi` (with native Wayland support built-in, replacing `rofi-wayland`) and `hyprshutdown` are both in the official Arch **`extra`** repository.
- **Decision:** Replace both `wofi` and `wlogout` with a single themed **`rofi`** installation, and use **`hyprshutdown`** for graceful session logout/reboot/poweroff.
- **Why Rofi over Fuzzel:** While Fuzzel is great for simple drun/dmenu, Rofi natively supports image-thumbnail grids (preserving the wallpaper thumbnail selector), custom keybinding/mode switching, Wi-Fi/audio/clipboard/power/cheat-sheet menus with a single consistent `.rasi` theme, and scales cleanly at 1.5x fractional scaling.
- **Safety:** Power menu requires explicit confirmation for Logout, Reboot, and Shutdown, and uses `hyprshutdown` instead of `hyprctl dispatch exit` or `loginctl kill-session`.

---

## 5. Status Bar: `waybar` (Retained & Modernized)

- **Availability:** `waybar` is in the official Arch **`extra`** repository.
- **Decision:** Retain **Waybar** rather than migrating to Quickshell.
- **Justification:** Waybar preserves the original circular-pill floating aesthetic, has mature Hyprland workspace/tray/battery/network/backlight/pulseaudio native modules (zero polling scripts needed for core laptop stats!), and uses minimal RAM (~25–35 MiB) on an 8 GiB system. Quickshell would require a full QML rewrite with higher maintenance overhead for no decisive gain here.
- **Improvements:**
  - Remove hardcoded `"output": "DP-1"` and negative top margin (`-27`).
  - Size cleanly for `1280x720` logical resolution (compact padding, 32–34px height).
  - Replace `custom/headset` and 1s `playerctl` polling with native `battery`, `network`, `backlight`, `pulseaudio` (with mic mute), `custom/power-profile`, `custom/notification`, and `clock`.

---

## 6. Notifications, Lock & Idle: `swaync`, `hyprlock`, `hypridle`, `hyprsunset`

- **Availability:** All four (`swaync`, `hyprlock`, `hypridle`, `hyprsunset`) are in the official Arch **`extra`** repository.
- **Decisions:**
  - **SwayNC:** Keep as the sole notification daemon. Fix unclosed CSS, fit `1280x720` logical height, and add OSD-style brightness/volume/keyboard-backlight/battery alerts.
  - **Hyprlock:** Keep vertical clock + circular avatar aesthetic, scaled cleanly to `1280x720` logical dimensions, using `$HOME` / XDG paths and Matugen colors.
  - **Hypridle:** Customizable timings (`150s` dim `intel_backlight`, `300s` lock, `330s` DPMS off, `1800s` suspend) with `before_sleep_cmd = loginctl lock-session` and idle inhibitor support.
  - **Hyprsunset:** Official Hyprland blue-light filter replacing the unmaintained `vibrance.glsl` hack for night-light mode.

---

## 7. Screenshots, Clipboard, Picker & Audio

- **Screenshots:** **`hyprshot`** (official `extra`, built on `grim` + `slurp`) replacing `grimblast`, saving to `~/Pictures/Screenshots` (XDG Pictures) with notification + clipboard copy.
- **Color Picker:** **`hyprpicker`** (official `extra`).
- **Clipboard:** **`cliphist`** + existing **`wl-clipboard`**, surfaced via Rofi (`Super + C`).
- **Audio Mixer:** **`wiremix`** (official `extra`, lightweight Rust TUI for PipeWire) launched in a floating Kitty window, replacing `pavucontrol`.
- **Network:** **`nmcli`** / **`nmtui`** (already installed via `networkmanager`), with a Rofi Wi-Fi selector + `nmtui` fallback.

---

## 8. Terminal & Keyboard-First CLI Stack

- **Terminal:** Keep **Kitty** (`0.51.1`, already installed). Fix `shell` (use user's default `$SHELL` / Bash rather than hardcoded `/usr/bin/zsh`), use `JetBrainsMono Nerd Font`, raise opacity to `0.85` (Aesthetic) / `0.95` (Battery) for readability, and use `$XDG_RUNTIME_DIR` for sockets.
- **Shell Evaluation (Bash vs. Zsh):** Keep **Bash** as the default login shell (already `5.3.20`, zero migration risk, no shell change without approval), enhanced with **`starship`**, **`fzf`**, **`zoxide`**, and clean non-breaking aliases. Provide an *optional* minimal Zsh config (`zsh`, `zsh-autosuggestions`, `zsh-syntax-highlighting`) if the user ever chooses to switch later.
- **Productivity Tools (All Official `extra`):**
  - **`neovim`** (modular Lua config, no bloated distro, no LSPs unless requested)
  - **`yazi`** (terminal file manager, `Super + E`)
  - **`tmux`** (persistent session support, `Super + M` / dedicated bind)
  - **`btop`** (system monitor, `Super + T`)
  - **`lazygit`** (Git TUI, `Super + G`)
  - **`fzf`**, **`zoxide`**, **`ripgrep`**, **`fd`**, **`eza`**, **`bat`**, **`starship`**, **`playerctl`**

---

## 9. Laptop Profiles & Battery Management

- **Two Profiles (Persisted in `~/.local/state/rice/profile`):**
  1. **Aesthetic (`120 Hz`):** `eDP-1` @ `120.00 Hz`, blur + shadows + smooth animations + translucent Kitty (`0.85`) + `awww` transitions.
  2. **Battery (`60 Hz`):** `eDP-1` @ `60.01 Hz`, blur/shadows off, fast/minimal animations, opaque Kitty (`0.95`), static wallpaper (`--transition-type none`), `power-profiles-daemon` (`power-saver` if installed), sensible brightness.
- **Battery Watcher:** Event-friendly systemd user timer (`60s` or `upower` / `udev` triggered) checking dynamic `/sys/class/power_supply/BAT*` capacity and alerting once per threshold (`20%`, `10%`, `5%`), resetting when `Charging` / `Full`. Never auto-shuts down.
- **Deployment:** Custom idempotent Bash deployment + rollback script (`deploy.sh` / `rollback.sh`) with `--dry-run`, dependency checks, conflict detection, timestamped backups, and per-component selection (more reliable and safer than GNU Stow for mixed XDG/state/template files).
