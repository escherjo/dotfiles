#!/bin/sh
# Session sauber beenden: via uwsm wenn aktiv, sonst normaler Hyprland-Exit.
if uwsm check is-active >/dev/null 2>&1; then
    exec uwsm stop
else
    exec hyprctl dispatch exit
fi
