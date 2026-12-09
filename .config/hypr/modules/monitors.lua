-- Monitor Configuration (Dell Inspiron 15 3520 eDP-1 + automatic external fallback)
return function(power)
    local refresh = power.is_battery() and "60.01" or "120.00"
    local scale = power.get_scale()

    -- Primary built-in panel: BOE 0x0A8A (1920x1080 @ 120Hz / 60.01Hz)
    hl.monitor({
        output   = "eDP-1",
        mode     = "1920x1080@" .. refresh,
        position = "0x0",
        scale    = scale,
        cm       = "srgb",
        vrr      = 0,
    })

    -- Automatic fallback for any external monitor (HDMI / USB-C / DP)
    hl.monitor({
        output   = "",
        mode     = "preferred",
        position = "auto",
        scale    = "auto",
    })
end
