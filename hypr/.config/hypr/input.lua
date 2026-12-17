-- https://wiki.hypr.land/Configuring/Basics/Variables/#input

hl.config({
    input = {
        kb_layout  = "us",       -- mehrere: "us,ch" + kb_options grp:shifts_toggle
        kb_options = "caps:escape",

        repeat_rate  = 40,
        repeat_delay = 600,
        numlock_by_default = true,

        follow_mouse = 2, -- Trackpad springt sonst rum

        touchpad = {
            natural_scroll       = true,
            disable_while_typing = true,
            scroll_factor        = 0.2,
            tap_to_click         = false,
            clickfinger_behavior = true,
        },
    },
})
