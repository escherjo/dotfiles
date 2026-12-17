#!/bin/sh
# Startet ein Programm als uwsm-Scope, wenn wir in einer uwsm-Session sind,
# sonst direkt. Damit läuft die Config in "Hyprland" UND "Hyprland (uwsm-managed)".
if uwsm check is-active >/dev/null 2>&1; then
    exec uwsm app -- "$@"
else
    exec "$@"
fi
