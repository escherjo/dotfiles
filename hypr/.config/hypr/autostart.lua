-- https://wiki.hypr.land/Configuring/Basics/Autostart/
-- launch.sh startet als uwsm-Scope wenn die Session uwsm-managed ist, sonst direkt.
-- Die systemd-Units (hypridle.service ...) NICHT global enablen, sonst starten sie auch unter GNOME.

local launch = "~/.config/hypr/scripts/launch.sh "

hl.on("hyprland.start", function()
    hl.exec_cmd(launch .. "noctalia")   -- Bar, Wallpaper, Notifications, OSD, Launcher, Polkit, Nightlight
    -- Idle/Lock macht Noctalia (noctalia/idle.toml)
    -- Pika-Hintergrunddienst für geplante Backups (~/.config/autostart wird unter Hyprland nicht ausgewertet)
    hl.exec_cmd(launch .. "flatpak run --command=pika-backup-monitor org.gnome.World.PikaBackup")
end)
