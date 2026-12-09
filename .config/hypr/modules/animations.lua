-- Animations & Bezier Curves (Smooth in Aesthetic mode, minimal in Battery mode)
return function(power)
    local is_bat = power.is_battery()

    hl.config({
        animations = {
            enabled = not is_bat,
        },
    })

    if is_bat then
        return
    end

    hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1.0},  {0.32, 1.0} } })
    hl.curve("wind",           { type = "bezier", points = { {0.05, 0.9},  {0.10, 1.0} } })
    hl.curve("winIn",          { type = "bezier", points = { {0.05, 0.9},  {0.10, 1.01} } })
    hl.curve("winOut",         { type = "bezier", points = { {0.70, 0.0},  {0.10, 1.0} } })
    hl.curve("almostLinear",   { type = "bezier", points = { {0.50, 0.5},  {0.75, 1.0} } })
    hl.curve("linear",         { type = "bezier", points = { {0.0,  0.0},  {1.0,  1.0} } })

    hl.animation({ leaf = "global",     enabled = true, speed = 8,    bezier = "default" })
    hl.animation({ leaf = "windows",    enabled = true, speed = 5,    bezier = "wind",         style = "slide" })
    hl.animation({ leaf = "windowsIn",  enabled = true, speed = 4.2,  bezier = "winIn",        style = "popin 85%" })
    hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.0,  bezier = "winOut",       style = "popin 85%" })
    hl.animation({ leaf = "windowsMove",enabled = true, speed = 4.0,  bezier = "wind",         style = "slide" })
    hl.animation({ leaf = "border",     enabled = true, speed = 5.0,  bezier = "easeOutQuint" })
    hl.animation({ leaf = "fadeIn",     enabled = true, speed = 1.8,  bezier = "almostLinear" })
    hl.animation({ leaf = "fadeOut",    enabled = true, speed = 1.5,  bezier = "almostLinear" })
    hl.animation({ leaf = "fade",       enabled = true, speed = 3.0,  bezier = "almostLinear" })
    hl.animation({ leaf = "layers",     enabled = true, speed = 4.0,  bezier = "easeOutQuint", style = "fade" })
    hl.animation({ leaf = "layersIn",   enabled = true, speed = 4.0,  bezier = "easeOutQuint", style = "fade" })
    hl.animation({ leaf = "layersOut",  enabled = true, speed = 2.5,  bezier = "linear",       style = "fade" })
    hl.animation({ leaf = "workspaces", enabled = true, speed = 4.5,  bezier = "wind",         style = "slide" })
end
