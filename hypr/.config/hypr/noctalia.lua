-- Noctalia-Shell: Bar, Control-Center, Launcher, Notifications, OSD, Wallpaper
-- https://docs.noctalia.dev/noctalia/compositor-settings/hyprland/

local mod = "SUPER"
local ipc = "noctalia msg "

-- Panels
hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd(ipc .. "panel-toggle launcher"))
hl.bind(mod .. " + C",     hl.dsp.exec_cmd(ipc .. "panel-toggle control-center")) -- Super+S ist der Scratchpad
hl.bind(mod .. " + V",     hl.dsp.exec_cmd(ipc .. "panel-toggle clipboard"))
hl.bind(mod .. " + comma", hl.dsp.exec_cmd(ipc .. "settings-toggle"))
hl.bind(mod .. " + tab",   hl.dsp.exec_cmd(ipc .. "window-switcher"))
hl.bind("ALT + tab",       hl.dsp.exec_cmd(ipc .. "window-switcher"))

-- Laptop-Tasten: Lautstärke / Helligkeit mit OSD
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(ipc .. "volume-up"),        { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(ipc .. "volume-down"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(ipc .. "volume-mute"),      { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(ipc .. "mic-mute"),         { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(ipc .. "brightness-up"),    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(ipc .. "brightness-down"),  { locked = true, repeating = true })

-- Settings-Fenster floating
hl.window_rule({
    name  = "noctalia-settings",
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size  = { 1080, 920 },
})

-- Blur für Bar/Panels/Dock/Notifications, eigene Layer-Animationen aus
hl.layer_rule({
    name  = "noctalia",
    match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" },
    no_anim      = true,
    ignore_alpha = 0.5,
    blur         = true,
    blur_popups  = true,
})
