-- Keyboard-First Keybindings & Cheat-Sheet Registry
local home = os.getenv("HOME") or ""
local config_dir = os.getenv("XDG_CONFIG_HOME") or (home .. "/.config")
local scripts = config_dir .. "/hypr/scripts"

local mainMod = "SUPER"
local terminal = "kitty"
local browser = "firefox"

-- Registry exported for automated KEYBINDINGS.md / Rofi cheat-sheet generation
local bindings = {}

local function reg(category, combo, desc, dispatcher, opts)
    table.insert(bindings, {
        category = category,
        combo    = combo,
        desc     = desc,
    })
    hl.bind(combo, dispatcher, opts)
end

-- ============================================================================
-- Applications & Productivity
-- ============================================================================
reg("Apps", mainMod .. " + Return", "Open terminal (Kitty)", hl.dsp.exec_cmd(terminal))
reg("Apps", mainMod .. " + D",      "Application launcher (Rofi)", hl.dsp.exec_cmd("rofi -show drun"))
reg("Apps", mainMod .. " + B",      "Open browser (Firefox)", hl.dsp.exec_cmd(browser))
reg("Apps", mainMod .. " + E",      "Terminal file manager (Yazi)", hl.dsp.exec_cmd(terminal .. " --title yazi -e yazi"))
reg("Apps", mainMod .. " + N",      "Editor (Neovim)", hl.dsp.exec_cmd(terminal .. " --title nvim -e nvim"))
reg("Apps", mainMod .. " + T",      "System monitor (Btop)", hl.dsp.exec_cmd(terminal .. " --title btop -e btop"))
reg("Apps", mainMod .. " + G",      "Git TUI (Lazygit)", hl.dsp.exec_cmd(terminal .. " --title lazygit -e lazygit"))
reg("Apps", mainMod .. " + CTRL + T", "Persistent Tmux session", hl.dsp.exec_cmd(terminal .. " --title tmux -e tmux new-session -A -s main"))
reg("Apps", mainMod .. " + O",      "Fuzzy file search (fzf)", hl.dsp.exec_cmd(terminal .. " --class floating-tui --title fzf-files -e " .. scripts .. "/fzf-open.sh"))
reg("Apps", mainMod .. " + M",      "Audio mixer (Wiremix)", hl.dsp.exec_cmd(terminal .. " --class floating-tui --title wiremix -e wiremix"))

-- ============================================================================
-- Window Management (Vim-style)
-- ============================================================================
reg("Windows", mainMod .. " + Q",         "Close focused window",     hl.dsp.window.close())
reg("Windows", mainMod .. " + F",         "Toggle fullscreen",        hl.dsp.window.fullscreen(0))
reg("Windows", mainMod .. " + V",         "Toggle floating",          hl.dsp.window.float({ action = "toggle" }))
reg("Windows", mainMod .. " + Backslash", "Toggle split orientation", hl.dsp.layout("togglesplit"))

-- Focus (H/J/K/L + Arrow keys)
reg("Windows", mainMod .. " + H", "Focus window left",  hl.dsp.focus({ direction = "left" }))
reg("Windows", mainMod .. " + L", "Focus window right", hl.dsp.focus({ direction = "right" }))
reg("Windows", mainMod .. " + K", "Focus window up",    hl.dsp.focus({ direction = "up" }))
reg("Windows", mainMod .. " + J", "Focus window down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Move windows (Super + Shift + H/J/K/L)
reg("Windows", mainMod .. " + SHIFT + H", "Move window left",  hl.dsp.window.move({ direction = "left" }))
reg("Windows", mainMod .. " + SHIFT + L", "Move window right", hl.dsp.window.move({ direction = "right" }))
reg("Windows", mainMod .. " + SHIFT + K", "Move window up",    hl.dsp.window.move({ direction = "up" }))
reg("Windows", mainMod .. " + SHIFT + J", "Move window down",  hl.dsp.window.move({ direction = "down" }))

-- Persistent scratchpad terminal
reg("Windows", mainMod .. " + Space", "Toggle scratchpad terminal", hl.dsp.exec_cmd(scripts .. "/scratchpad.sh"))

-- Mouse drag/resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- ============================================================================
-- Vim-Style Resize Submap (Safe Exit: Escape, Return, or Super+R)
-- ============================================================================
reg("Resize Mode", mainMod .. " + R", "Enter window resize mode", hl.dsp.submap("resize"))
hl.define_submap("resize", "reset", function()
    hl.bind("H", hl.dsp.window.resize({ exact = false, x = -30, y = 0 }),  { repeating = true })
    hl.bind("L", hl.dsp.window.resize({ exact = false, x = 30,  y = 0 }),  { repeating = true })
    hl.bind("K", hl.dsp.window.resize({ exact = false, x = 0,   y = -30 }), { repeating = true })
    hl.bind("J", hl.dsp.window.resize({ exact = false, x = 0,   y = 30 }),  { repeating = true })
    hl.bind("Escape", hl.dsp.submap("reset"))
    hl.bind("Return", hl.dsp.submap("reset"))
    hl.bind(mainMod .. " + R", hl.dsp.submap("reset"))
end)

-- ============================================================================
-- Workspaces (1-10 + Cycling)
-- ============================================================================
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i }))
end
table.insert(bindings, { category = "Workspaces", combo = mainMod .. " + 1..0", desc = "Switch to workspace 1-10" })
table.insert(bindings, { category = "Workspaces", combo = mainMod .. " + SHIFT + 1..0", desc = "Move window to workspace 1-10" })

reg("Workspaces", mainMod .. " + Tab",          "Next workspace",     hl.dsp.focus({ workspace = "e+1" }))
reg("Workspaces", mainMod .. " + SHIFT + Tab",  "Previous workspace", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- ============================================================================
-- Menus, Desktop, Theme & Utilities
-- ============================================================================
reg("Desktop", mainMod .. " + C",         "Clipboard history (Rofi)",   hl.dsp.exec_cmd(scripts .. "/rofi-clipboard.sh"))
reg("Desktop", mainMod .. " + P",         "Power menu (Rofi)",          hl.dsp.exec_cmd(scripts .. "/rofi-power.sh"))
reg("Desktop", mainMod .. " + CTRL + L",  "Lock screen (Hyprlock)",     hl.dsp.exec_cmd("pidof hyprlock || hyprlock"))
reg("Desktop", mainMod .. " + SHIFT + R", "Reload Hyprland config",     hl.dsp.reload_config())
reg("Desktop", mainMod .. " + W",         "Wallpaper selector",         hl.dsp.exec_cmd(scripts .. "/wallpaper-select.sh"))
reg("Desktop", mainMod .. " + SHIFT + W", "Random static wallpaper",    hl.dsp.exec_cmd(scripts .. "/wallpaper-random.sh"))
reg("Desktop", mainMod .. " + ALT + W",   "Live wallpaper (AC only)",   hl.dsp.exec_cmd(scripts .. "/wallpaper-live.sh"))
reg("Desktop", mainMod .. " + A",         "Notification center",        hl.dsp.exec_cmd("swaync-client -t -sw"))
reg("Desktop", mainMod .. " + S",         "Quick settings menu",        hl.dsp.exec_cmd(scripts .. "/rofi-quicksettings.sh"))
reg("Desktop", mainMod .. " + I",         "Wi-Fi manager (Rofi)",       hl.dsp.exec_cmd(scripts .. "/rofi-wifi.sh"))
reg("Desktop", mainMod .. " + slash",     "Keybinding cheat-sheet",     hl.dsp.exec_cmd(scripts .. "/rofi-keybinds.sh"))
reg("Desktop", mainMod .. " + SHIFT + C", "Color picker (Hyprpicker)",  hl.dsp.exec_cmd("hyprpicker -a"))
reg("Desktop", mainMod .. " + SHIFT + N", "Toggle night light",         hl.dsp.exec_cmd(scripts .. "/hyprsunset-toggle.sh"))
reg("Desktop", mainMod .. " + SHIFT + B", "Toggle Aesthetic/Battery",   hl.dsp.exec_cmd(scripts .. "/profile-switch.sh toggle"))
reg("Desktop", mainMod .. " + ALT + R",   "Toggle 120Hz / 60Hz refresh",hl.dsp.exec_cmd(scripts .. "/refresh-toggle.sh"))

-- Screenshots
reg("Screenshots", "Print",         "Region screenshot (Hyprshot)",      hl.dsp.exec_cmd(scripts .. "/screenshot.sh region"))
reg("Screenshots", "SHIFT + Print", "Full-screen screenshot (Hyprshot)", hl.dsp.exec_cmd(scripts .. "/screenshot.sh output"))

-- ============================================================================
-- Hardware Media, Audio & Brightness Controls
-- ============================================================================
reg("Hardware", "XF86AudioRaiseVolume", "Volume up (+5%)",   hl.dsp.exec_cmd(scripts .. "/osd-notify.sh vol-up"),   { locked = true, repeating = true })
reg("Hardware", "XF86AudioLowerVolume", "Volume down (-5%)", hl.dsp.exec_cmd(scripts .. "/osd-notify.sh vol-down"), { locked = true, repeating = true })
reg("Hardware", "XF86AudioMute",        "Mute speaker",      hl.dsp.exec_cmd(scripts .. "/osd-notify.sh vol-mute"), { locked = true })
reg("Hardware", "XF86AudioMicMute",     "Mute microphone",   hl.dsp.exec_cmd(scripts .. "/osd-notify.sh mic-mute"), { locked = true })
reg("Hardware", mainMod .. " + SHIFT + M", "Mute microphone (shortcut)", hl.dsp.exec_cmd(scripts .. "/osd-notify.sh mic-mute"), { locked = true })

reg("Hardware", "XF86MonBrightnessUp",   "Brightness up (+5%)",   hl.dsp.exec_cmd(scripts .. "/osd-notify.sh bri-up"),   { locked = true, repeating = true })
reg("Hardware", "XF86MonBrightnessDown", "Brightness down (-5%)", hl.dsp.exec_cmd(scripts .. "/osd-notify.sh bri-down"), { locked = true, repeating = true })

reg("Hardware", "XF86KbdBrightnessUp",   "Keyboard backlight up",    hl.dsp.exec_cmd(scripts .. "/osd-notify.sh kbd-cycle"), { locked = true })
reg("Hardware", "XF86KbdBrightnessDown", "Keyboard backlight down",  hl.dsp.exec_cmd(scripts .. "/osd-notify.sh kbd-down"),  { locked = true })
reg("Hardware", mainMod .. " + F2",      "Cycle keyboard backlight", hl.dsp.exec_cmd(scripts .. "/osd-notify.sh kbd-cycle"), { locked = true })

reg("Hardware", "XF86AudioPlay",  "Media play/pause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
reg("Hardware", "XF86AudioPause", "Media play/pause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
reg("Hardware", "XF86AudioNext",  "Media next",       hl.dsp.exec_cmd("playerctl next"),       { locked = true })
reg("Hardware", "XF86AudioPrev",  "Media previous",   hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

return bindings
