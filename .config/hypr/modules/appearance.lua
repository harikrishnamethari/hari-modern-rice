-- Appearance, General Layout, Decoration, Blur, Shadows & Misc
return function(power, theme)
    local is_bat = power.is_battery()

    hl.config({
        general = {
            gaps_in          = 5,
            gaps_out         = is_bat and 10 or 16,
            border_size      = 2,
            resize_on_border = true,
            allow_tearing    = false,
            layout           = "dwindle",

            col = {
                active_border   = { colors = { theme.accent, theme.accent_secondary }, angle = 45 },
                inactive_border = theme.inactive_border,
            },
        },

        decoration = {
            rounding         = 10,
            rounding_power   = 2,
            active_opacity   = 1.0,
            inactive_opacity = is_bat and 1.0 or 0.94,

            shadow = {
                enabled      = not is_bat,
                range        = 8,
                render_power = 3,
                color        = theme.shadow,
            },

            blur = {
                enabled  = not is_bat,
                size     = 4,
                passes   = 2,
                vibrancy = 0.1696,
            },
        },

        dwindle = {
            pseudotile     = true,
            preserve_split = true,
        },

        misc = {
            force_default_wallpaper  = 0,
            disable_hyprland_logo    = true,
            disable_splash_rendering = true,
            vfr                      = true,
            vrr                      = 0,
        },

        xwayland = {
            force_zero_scaling = true,
        },

        binds = {
            allow_workspace_cycles = true,
            workspace_back_and_forth = true,
        },
    })
end
