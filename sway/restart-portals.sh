#!/usr/bin/env bash
# Run once per login, from the sway config.
# xdg-desktop-portal can survive a logout with a broken GTK backend, which makes
# apps (waybar included) wait on timeouts in the next session. Start both fresh.
set -uo pipefail
export XDG_CURRENT_DESKTOP=sway
vars=(DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP)
# wlr does screen sharing, gtk the rest.
units=(xdg-desktop-portal-wlr.service xdg-desktop-portal-gtk.service xdg-desktop-portal.service)

# The services need this session's display before they start.
dbus-update-activation-environment --systemd "${vars[@]}"
systemctl --user reset-failed "${units[@]}" 2>/dev/null
systemctl --user restart "${units[@]}"
