# **`Alex` Hyprland Dotfiles**

My dotfiles to follow DRY principle...

> [!WARNING]
> "This setup is a personal, minimal configuration. Don't use it blindly; instead, explore and customize it to fit your specific needs. If you're new to Linux, start with a user-friendly distro like Mint or Ubuntu before attempting this.

## Packages

### Official Repo
Needed
```
hyprpicker hyprpaper neovim noto-fonts noto-fonts-emoji noto-fonts-extra noto-fonts-cjk waybar gnome-terminal chromium cava scrcpy nemo rofi-wayland cmus copyq fastfetch
```


## Installation

- Create a `.dotfiles` folder at `~/`

- Clone this repo inside your `.dotfiles` folder in your home directory.


```bash
git clone https://github.com/alexoterol/dotfiles.git
```

- Edit `~/.config/hypr/hyprland.conf` to only include `source = ~/.dotfiles/hyprland/hyprland.conf`
```bash
echo 'source = ~/.dotfiles/hyprland/hyprland.conf' > ~/.config/hypr/hyprland.conf
```

- Reboot

## Extras

- [NvChad](https://nvchad.com/) a preconfigured neovim setup