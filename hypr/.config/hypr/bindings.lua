-- https://wiki.hypr.land/Configuring/Basics/Binds/
-- Noctalia-Binds (Launcher, Control-Center, Medientasten) sind in noctalia.lua

local terminal    = "ghostty"
local browser     = "brave-browser"
local fileManager = "nautilus"
local scripts     = "~/.config/hypr/scripts/"

local mod = "SUPER" -- Windows-Taste

-- Programme
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mod .. " + N",      hl.dsp.exec_cmd(fileManager))
hl.bind(mod .. " + B",      hl.dsp.exec_cmd(browser))
hl.bind(mod .. " + W",      hl.dsp.window.close())
hl.bind(mod .. " + M",      hl.dsp.exec_cmd(scripts .. "exit.sh")) -- Session beenden (uwsm-aware)

-- Fokus (vim-Tasten)
hl.bind(mod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mod .. " + j", hl.dsp.focus({ direction = "down" }))
hl.bind(mod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mod .. " + l", hl.dsp.focus({ direction = "right" }))

-- Fenster tauschen (vim-Tasten; Ctrl statt Shift, weil Super+Shift+L sperrt)
hl.bind(mod .. " + CTRL + h", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mod .. " + CTRL + j", hl.dsp.window.swap({ direction = "down" }))
hl.bind(mod .. " + CTRL + k", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mod .. " + CTRL + l", hl.dsp.window.swap({ direction = "right" }))

-- Tiling
hl.bind(mod .. " + E",         hl.dsp.layout("togglesplit")) -- nebeneinander ↔ übereinander
hl.bind(mod .. " + P",         hl.dsp.window.pseudo())
hl.bind(mod .. " + T",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + A",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + F",         hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
-- Super+O schaltet den Split durch: 2/3 → 1/3 → 50/50
local splitRatios = { "1.33", "0.67", "1.0" }
local splitIndex  = 0
hl.bind(mod .. " + O", function()
    splitIndex = splitIndex % #splitRatios + 1
    hl.dispatch(hl.dsp.layout("splitratio " .. splitRatios[splitIndex] .. " exact"))
end)

-- Workspaces: Super+[1-0] wechseln, Super+Shift+[1-0] Fenster verschieben
for i = 1, 10 do
    local key = i % 10
    hl.bind(mod .. " + " .. key,            hl.dsp.focus({ workspace = i }))
    hl.bind(mod .. " + SHIFT + " .. key,    hl.dsp.window.move({ workspace = i }))
end
hl.bind(mod .. " + ALT + left",  hl.dsp.focus({ workspace = "-1" }))
hl.bind(mod .. " + ALT + right", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mod .. " + mouse_down",  hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up",    hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad
hl.bind(mod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Fenster mit Maus verschieben / grössenändern
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Fenster mit Tastatur grössenändern
hl.bind(mod .. " + SHIFT + right", hl.dsp.window.resize({ x =  30, y =   0, relative = true }), { repeating = true })
hl.bind(mod .. " + SHIFT + left",  hl.dsp.window.resize({ x = -30, y =   0, relative = true }), { repeating = true })
hl.bind(mod .. " + SHIFT + up",    hl.dsp.window.resize({ x =   0, y = -30, relative = true }), { repeating = true })
hl.bind(mod .. " + SHIFT + down",  hl.dsp.window.resize({ x =   0, y =  30, relative = true }), { repeating = true })

-- Media (playerctl)
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Sperren
hl.bind(mod .. " + SHIFT + L", hl.dsp.exec_cmd("noctalia msg session lock"))

-- Mac-Style Delete
hl.bind(mod .. " + backspace", hl.dsp.exec_cmd("wtype -k delete"))

-- Screenshots (Noctalia: Datei nach ~/Desktop + Clipboard, siehe noctalia/screenshot.toml)
hl.bind(mod .. " + ALT + 4",         hl.dsp.exec_cmd("noctalia msg screenshot-region"))
hl.bind(mod .. " + ALT + 5",         hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"))
hl.bind(mod .. " + ALT + SHIFT + 4", hl.dsp.exec_cmd("noctalia msg screenshot-annotate"))
hl.bind("Print",                     hl.dsp.exec_cmd("noctalia msg screenshot-region"))

-- Screen-Recording an/aus (Noctalia-Plugin noctalia/screen_recorder, braucht gpu-screen-recorder)
hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd("noctalia msg plugin noctalia/screen_recorder:service all toggle"))

-- rofi als Dateibrowser (Launcher/Fensterwechsel macht Noctalia)
hl.bind(mod .. " + R", hl.dsp.exec_cmd("pkill -x rofi || rofi -show filebrowser"))
