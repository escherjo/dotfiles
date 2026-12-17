-- https://wiki.hypr.land/Configuring/Basics/Variables/

local theme = require("~/.config/themes/catppucin/hyprland")

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,
        border_size = 2,
        col = {
            active_border   = theme.active_border,
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = false,
        allow_tearing    = false, -- https://wiki.hypr.land/Configuring/Tearing/
        layout = "dwindle",
    },

    decoration = {
        rounding = 0,
        shadow = { enabled = true, range = 4, render_power = 4, color = "rgba(1a1a1aee)" },
        blur   = { enabled = true, size = 5, passes = 3, vibrancy = 0.25 },
    },

    animations = { enabled = true },

    -- https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/
    -- (pseudotile ist seit 0.56 immer verfügbar, Super+P)
    dwindle = {
        preserve_split = true,
        force_split    = 2, -- immer rechts splitten
    },

    -- https://wiki.hypr.land/Configuring/Layouts/Master-Layout/
    master = { new_status = "master" },

    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        focus_on_activate        = true,
        on_focus_under_fullscreen = 1,
    },

    cursor = { hide_on_key_press = true },

    group = {
        col = { border_active = theme.active_border },
    },
})

-- https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}   } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}   } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}      } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1.0} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}    } })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true,  speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = false })
