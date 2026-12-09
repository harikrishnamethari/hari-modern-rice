-- Window & Layer Rules (Hyprland 0.57.2 Native Lua API)

hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- Floating TUI utilities (wiremix, nmtui, fzf-open, etc.)
hl.window_rule({
    name   = "floating-tui-popups",
    match  = { class = "^floating-tui$" },
    float  = true,
    center = true,
    size   = "820 520",
})

-- File dialogs / authentication / portals
hl.window_rule({
    name   = "floating-dialogs",
    match  = { class = "^(xdg-desktop-portal-gtk|org\\.freedesktop\\.impl\\.portal\\.desktop\\.gtk)$" },
    float  = true,
    center = true,
    size   = "860 540",
})

-- Layer rules for smooth UI surfaces
hl.layer_rule({
    name         = "rofi-layer",
    match        = { namespace = "^rofi$" },
    blur         = true,
    ignore_alpha = 0.2,
})

hl.layer_rule({
    name         = "swaync-control-center",
    match        = { namespace = "^swaync-control-center$" },
    blur         = true,
    ignore_alpha = 0.2,
})

hl.layer_rule({
    name         = "swaync-notification-window",
    match        = { namespace = "^swaync-notification-window$" },
    blur         = true,
    ignore_alpha = 0.2,
})

hl.layer_rule({
    name         = "waybar-layer",
    match        = { namespace = "^waybar$" },
    blur         = true,
    ignore_alpha = 0.2,
})
