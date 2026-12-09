-- Input Configuration (Dell Inspiron 15 3520 US Keyboard & Elan Touchpad)
hl.config({
    input = {
        kb_layout    = "us",
        kb_variant   = "",
        kb_options   = "",
        follow_mouse = 1,
        sensitivity  = 0.0,
        repeat_delay = 300,
        repeat_rate  = 35,

        touchpad = {
            natural_scroll       = true,
            tap_to_click         = true,
            tap_and_drag         = true,
            disable_while_typing = true,
            scroll_factor        = 1.0,
        },
    },
})

-- Explicit per-device tuning for the verified Elan touchpad
hl.device({
    name                 = "ven_04f3:00-04f3:3259-touchpad",
    sensitivity          = 0.15,
    accel_profile        = "adaptive",
    natural_scroll       = true,
    tap_to_click         = true,
    disable_while_typing = true,
})
