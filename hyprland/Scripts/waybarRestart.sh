#!/usr/bin/bash

killall waybar
killall swaync

waybar -c ~/.dotfiles/waybar/config -s ~/.dotfiles/waybar/style.css &
swaync -s ~/.dotfiles/swaync/style.css -c ~/.dotfiles/swaync/config.json &

