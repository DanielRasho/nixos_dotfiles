#!/usr/bin/env bash
sleep 3

# Notification daemon
dunst &
# Compositor
picom &
# systray battery icon
cbatticon -u 5 &
# systray volume
volumeicon &
# Red light display.
# redshift-gtk &
# Automounting disk.
udiskie -t &
# Network manager applet
nm-applet &
# Restore wallpaper (set one with: feh --bg-fill /path/to/image)
[ -x "$HOME/.fehbg" ] && "$HOME/.fehbg" &
# Setting up right brightness
brightnessctl set 45 &

"$(dirname "$0")/scripts/scripScreen.sh" &
#"$(dirname "$0")/scripts/setupScreen.sh" &
