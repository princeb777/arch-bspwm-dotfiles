#!/bin/sh
# ~/.xinitrc

# Start sxhkd if not running
pgrep -x sxhkd >/dev/null || sxhkd &

# Start picom if not running
pgrep -x picom >/dev/null || picom --config ~/.config/picom/picom.conf &

# Start wallpaper script (avoid multiple instances)
pgrep -f wallpaper.sh >/dev/null || ~/.config/bspwm/scripts/wallpaper.sh &

xinput set-prop 11 "libinput Tapping Enabled" 1 &
xinput set-prop 15 "libinput Tapping Enabled" 1 &

# Finally start bspwm
exec bspwm
