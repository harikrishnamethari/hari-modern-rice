# Keybindings Reference

Generated from [keybinds.lua](file:///home/hari/Projects/By-LeyzS-Arch-Hyprland-Dotfiles/.config/hypr/modules/keybinds.lua). `SUPER` = Windows key.  
Searchable live in-session via **`SUPER + /`**.

## Applications & Productivity
| Keybinding | Action |
|---|---|
| `SUPER + Return` | Open terminal (`kitty`) |
| `SUPER + D` | Application launcher (`rofi -show drun`) |
| `SUPER + B` | Browser (`firefox`) |
| `SUPER + E` | Terminal file manager (`yazi`) |
| `SUPER + N` | Editor (`nvim`) |
| `SUPER + T` | System monitor (`btop`) |
| `SUPER + G` | Git TUI (`lazygit`) |
| `SUPER + CTRL + T` | Persistent Tmux session (`tmux new-session -A -s main`) |
| `SUPER + O` | Fuzzy file search (`fd` + `fzf` + `nvim`) |
| `SUPER + M` | Audio mixer (`wiremix`) |

## Window Management & Workspaces
| Keybinding | Action |
|---|---|
| `SUPER + Q` | Close focused window |
| `SUPER + F` | Toggle fullscreen |
| `SUPER + V` | Toggle floating |
| `SUPER + \` | Toggle split orientation |
| `SUPER + H / J / K / L` | Vim-style focus (left / down / up / right) |
| `SUPER + Arrow Keys` | Focus window (left / down / up / right) |
| `SUPER + SHIFT + H / J / K / L` | Move window (left / down / up / right) |
| `SUPER + Space` | Toggle persistent scratchpad terminal |
| `SUPER + R` | Enter **Resize Mode** (`H/J/K/L` resize; `Esc` / `Enter` / `SUPER + R` to exit) |
| `SUPER + 1..0` | Switch to workspace `1–10` |
| `SUPER + SHIFT + 1..0` | Move window to workspace `1–10` |
| `SUPER + Tab` / `SUPER + SHIFT + Tab` | Cycle next / previous workspace |
| `SUPER + LMB / RMB` | Drag / resize window with mouse |

## Desktop, Menus & Laptop Controls
| Keybinding | Action |
|---|---|
| `SUPER + C` | Clipboard history (`cliphist` + Rofi) |
| `SUPER + P` | Power menu (Rofi + `hyprshutdown` with confirmation) |
| `SUPER + CTRL + L` | Lock screen (`hyprlock`) |
| `SUPER + SHIFT + R` | Reload Hyprland configuration |
| `SUPER + W` | Wallpaper thumbnail selector (`awww` + `matugen`) |
| `SUPER + SHIFT + W` | Random static wallpaper |
| `SUPER + ALT + W` | Live video wallpaper (AC-only, optional `mpvpaper`) |
| `SUPER + A` | Notification center (`swaync`) |
| `SUPER + S` | Quick settings menu (Rofi) |
| `SUPER + I` | Wi-Fi manager (`nmcli` + Rofi) |
| `SUPER + /` | Searchable keybinding cheat-sheet |
| `SUPER + SHIFT + C` | Color picker (`hyprpicker`) |
| `SUPER + SHIFT + N` | Toggle Night Light (`hyprsunset`) |
| `SUPER + SHIFT + B` | Toggle Aesthetic (`120Hz`) / Battery (`60Hz`) profile |
| `SUPER + ALT + R` | Toggle display refresh rate (`120Hz` / `60.01Hz`) |
| `Print` / `SHIFT + Print` | Region / Full-screen screenshot (`hyprshot`) |
| `SUPER + SHIFT + M` / `XF86AudioMicMute` | Toggle microphone mute |
| `SUPER + F2` / `XF86KbdBrightnessUp` | Cycle keyboard backlight (`dell::kbd_backlight`) |
| `XF86AudioRaiseVolume` / `LowerVolume` / `Mute` | Speaker volume & mute (`wpctl`) |
| `XF86MonBrightnessUp` / `Down` | Display brightness (`intel_backlight`) |
| `XF86AudioPlay` / `Next` / `Prev` | Media playback (`playerctl`) |
