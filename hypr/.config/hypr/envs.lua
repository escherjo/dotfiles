-- Env-Variablen für Prozesse, die Hyprland startet.
-- Unter uwsm zusätzlich in ~/.config/uwsm/env pflegen (für systemd-gestartete Apps).

hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("XDG_TERMINAL", "ghostty")
hl.env("TERMINAL", "ghostty")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GDK_SCALE", "2")

-- Gum confirm passend zum Terminal-Theme
hl.env("GUM_CONFIRM_PROMPT_FOREGROUND", "6")     -- Cyan
hl.env("GUM_CONFIRM_SELECTED_FOREGROUND", "0")   -- Black
hl.env("GUM_CONFIRM_SELECTED_BACKGROUND", "2")   -- Green
hl.env("GUM_CONFIRM_UNSELECTED_FOREGROUND", "0") -- Black
hl.env("GUM_CONFIRM_UNSELECTED_BACKGROUND", "8") -- Dark grey
