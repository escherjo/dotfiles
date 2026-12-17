-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/

-- Maximize-Requests von Apps ignorieren
hl.window_rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- XWayland-Drag-Probleme
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})

-- Terminal leicht transparent (aktiv / inaktiv)
hl.window_rule({ name = "ghostty-opacity", match = { class = "^(com\\.mitchellh\\.ghostty)$" }, opacity = "0.9 0.8" })

-- Floating
for _, class in ipairs({
    "vlc",
    "Signal",                     -- Signal-Gtk
    "yad",                        -- Protontricks-Gtk
    "eog",                        -- Imageviewer-Gtk
    "pavucontrol",
    "blueman-manager",
    "nm-applet",
    "nm-connection-editor",
    "btop",
    "wiremix",
    "gnome-terminal",
    "org.gnome.Nautilus",
    "org.gnome.NautilusPreviewer",
}) do
    hl.window_rule({ name = "float-" .. class, match = { class = "^(" .. class .. ")$" }, float = true })
end
