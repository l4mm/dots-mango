#!/bin/sh
# Prefer the current desktop/session name. For minimal dwl setups, detect compositor.
session=${XDG_CURRENT_DESKTOP:-${DESKTOP_SESSION:-}}
if [ -z "$session" ]; then
    for compositor in dwl sway Hyprland river wayfire labwc niri; do
        if pgrep -u "$(id -u)" -x "$compositor" >/dev/null 2>&1; then
            session=$compositor
            break
        fi
    done
fi
session=${session:-wayland}
# ID is lowercase and machine-friendly (e.g., void, arch, fedora).
distro=linux
if [ -r /etc/os-release ]; then
    distro=$(sed -n 's/^ID=//p' /etc/os-release | head -n 1 | tr -d '"')
    [ -n "$distro" ] || distro=linux
fi
printf '%s::%s\n' "$session" "$distro"
