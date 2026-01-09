#!/usr/bin/bash

#Restart Waybar and swaync

killall waybar
killall swaync
waybar -c ~/.dotfiles/waybar/config -s ~/.dotfiles/waybar/style.css &
swaync -s ~/.dotfiles/swaync/style.css -c ~/.dotfiles/swaync/config.json &
notify-send --app-name=HOME -i ~/.config/dotfiles/fastfetch/moon.png Hello
