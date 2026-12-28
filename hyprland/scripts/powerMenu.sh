#!/bin/bash

choice=$(printf '%s\n' "[suspend]" "[log out]" "[reboot]" "[power off]" |
    rofi -config ~/.dotfiles/rofi/apps.rasi -dmenu -i -p "power:" \
        -theme-str 'window { width: 320px; height: 300px; }')

case "$choice" in
    "[suspend]")   systemctl suspend ;;
    "[log out]")   hyprctl dispatch 'hl.dsp.exit()' ;;
    "[reboot]")    systemctl reboot ;;
    "[power off]") systemctl poweroff ;;
esac
