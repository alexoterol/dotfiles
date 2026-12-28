-- Apps that start with Hyprland (not re-run on config reload)

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper -c ~/.dotfiles/hyprland/hyprpaper.conf")
    hl.exec_cmd("waybar -c ~/.dotfiles/waybar/config -s ~/.dotfiles/waybar/style.css")
    hl.exec_cmd("swaync")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)
