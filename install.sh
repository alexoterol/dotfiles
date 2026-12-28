#!/bin/bash
# Links ~/.config to this repo. Safe to run again; anything replaced is kept as *.bak-<date>.
set -euo pipefail

dots="$HOME/.dotfiles"
config="${XDG_CONFIG_HOME:-$HOME/.config}"
stamp=$(date +%Y%m%d-%H%M%S)

if [[ "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)" != "$(cd "$dots" 2>/dev/null && pwd -P)" ]]; then
    echo "This repo has to live at $dots (the configs use that path)." >&2
    exit 1
fi

backup() {
    if [[ -e "$1" || -L "$1" ]]; then
        mv "$1" "$1.bak-$stamp"
        echo "backup  $1.bak-$stamp"
    fi
}

mkdir -p "$config/hypr" "$HOME/Pictures/Screenshots"

# Hyprland
entry="$config/hypr/hyprland.lua"
line='require(os.getenv("HOME") .. "/.dotfiles/hyprland/hyprland")'
if [[ "$(cat "$entry" 2>/dev/null)" != "$line" ]]; then
    backup "$entry"
    echo "$line" > "$entry"
    echo "wrote   $entry"
fi

# SwayNC
if [[ "$(readlink "$config/swaync" 2>/dev/null)" != "$dots/swaync" ]]; then
    backup "$config/swaync"
    ln -s "$dots/swaync" "$config/swaync"
    echo "linked  $config/swaync"
fi

for cmd in hyprpaper waybar swaync rofi kitty hyprshot hyprpicker brightnessctl playerctl pavucontrol btop; do
    command -v "$cmd" >/dev/null || echo "missing $cmd"
done
[[ -n "$(fc-list "JetBrainsMono Nerd Font" 2>/dev/null)" ]] || echo "missing JetBrainsMono Nerd Font (ttf-jetbrains-mono-nerd)"

echo "Done. Log out and back in, or run: hyprctl reload"
