-- Define your default programs

local terminal = "kitty -c ~/.dotfiles/kitty/kitty.conf"

return {
    terminal    = terminal,
    terminal2   = "gnome-terminal",
    fileManager = "dolphin",
    editor      = terminal .. " nvim",
    menu        = "rofi -config ~/.dotfiles/rofi/apps.rasi",
    scripts     = "~/.dotfiles/hyprland/scripts/",
}
