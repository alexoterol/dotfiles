#!/bin/bash

killall waybar
waybar -c ~/.dotfiles/waybar/lumi-config -s ~/.dotfiles/waybar/style.css &

