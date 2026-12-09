# Package Dependency Manifest

All core desktop and productivity packages are verified in the official Arch Linux **`core`** and **`extra`** repositories.

---

## 1. Existing System Packages (Already Installed)
`base`, `brightnessctl`, `btrfs-progs`, `efibootmgr`, `fastfetch`, `firefox`, `git`, `grub`, `hyprland` (`0.57.2`), `hyprpolkitagent`, `intel-media-driver`, `intel-ucode`, `jq`, `kitty` (`0.51.1`), `libnotify`, `linux`, `linux-firmware`, `man-db`, `man-pages`, `nano`, `networkmanager`, `noto-fonts`, `noto-fonts-emoji`, `pipewire-alsa`, `pipewire-pulse`, `python-gobject`, `snap-pac`, `snapper`, `sof-firmware`, `sudo`, `ttf-jetbrains-mono-nerd`, `unzip`, `vim`, `vulkan-intel`, `wireplumber`, `wl-clipboard`, `xdg-desktop-portal-gtk`, `xdg-desktop-portal-hyprland`, `xorg-xwayland`.

---

## 2. Essential Desktop Packages (Missing — Official `extra`)
| Package | Purpose |
|---|---|
| `awww` | Wallpaper daemon & smooth transitions (official successor to `swww`) |
| `matugen` | Material You dynamic color generator |
| `rofi` | Native Wayland launcher, menus, wallpaper grid, power & Wi-Fi menus |
| `waybar` | Status bar |
| `swaync` | Notification daemon & control center |
| `hyprlock` | GPU-accelerated lock screen |
| `hypridle` | Idle management daemon |
| `hyprshutdown` | Graceful Hyprland session termination |
| `hyprshot` | Region/output screenshot tool |
| `hyprpicker` | Wayland color picker |
| `hyprsunset` | Blue-light / night-light filter |
| `cliphist` | Clipboard history manager |
| `wiremix` | PipeWire TUI audio mixer |
| `playerctl` | Media player MPRIS control |
| `power-profiles-daemon` | Power profile switching (`power-saver` / `balanced`) |
| `upower` | Battery property discovery |

## 3. Productivity & Terminal Packages (Missing — Official `extra`)
`neovim`, `yazi`, `tmux`, `btop`, `lazygit`, `starship`, `fzf`, `zoxide`, `ripgrep`, `fd`, `eza`, `bat`

## 4. Optional Aesthetic / Media Packages
- **Official `extra`:** `cava` (audio visualizer), `ffmpeg` (thumbnail extraction for live wallpapers), `qt6ct` (Qt6 theming)
- **AUR-only:** `mpvpaper` (optional live `.mp4` video wallpapers, AC-power gated)

## 5. Redundant / Removed Upstream Packages
Replaced and **not** needed: `swww`, `hyprpaper`, `wofi`, `wlogout`, `pywal16`, `grimblast`, `polkit-gnome`, `tilix`, `thunar`, `nemo`, `pavucontrol`, `headsetcontrol`, `zsh`.

---

## Proposed Installation Commands (Review Before Running)

**Essential Desktop:**
```bash
sudo pacman -S --needed awww matugen rofi waybar swaync hyprlock hypridle hyprshutdown hyprshot hyprpicker hyprsunset cliphist wiremix playerctl power-profiles-daemon upower
```

**Terminal & CLI Productivity:**
```bash
sudo pacman -S --needed neovim yazi tmux btop lazygit starship fzf zoxide ripgrep fd eza bat
```

**Optional Aesthetic / Media (Official):**
```bash
sudo pacman -S --needed cava ffmpeg qt6ct
```
