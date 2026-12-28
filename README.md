# **`Alex` Hyprland Dotfiles**

My dotfiles to follow the DRY principle: a minimal gruvbox desktop with sharp corners, for Hyprland's **Lua** config.

New here? Install it, then read [Daily use](#daily-use).

![Black hole wallpaper](wallpapers/blackhole.png)

> [!WARNING]
> This setup is a personal, minimal configuration. Explore and customize it to fit your specific needs. If you're new to Linux, start with a user-friendly distro like Mint or Ubuntu before attempting this.

## Requirements

Arch Linux and Hyprland **0.57** or newer. Hyprland now reads `hyprland.lua`; when that file exists, the old `hyprland.conf` is ignored.

### Official repos

Needed:

```bash
sudo pacman -S --needed hyprland hyprpaper hyprpicker hyprshot hyprpolkitagent waybar swaync rofi kitty \
    ttf-jetbrains-mono-nerd noto-fonts noto-fonts-emoji brightnessctl playerctl pavucontrol networkmanager btop
```

Apps I use (change them in `hyprland/defaultPrograms.lua`):

```bash
sudo pacman -S --needed neovim dolphin gnome-terminal cava cmus copyq fastfetch noto-fonts-extra noto-fonts-cjk
```

### AUR

```bash
yay -S brave-bin gruvbox-plus-icon-theme
```

## Installation

1. Clone the repo to `~/.dotfiles`. The configs use that exact path.

   ```bash
   git clone https://github.com/alexoterol/dotfiles.git ~/.dotfiles
   ```

2. Run the installer.

   ```bash
   ~/.dotfiles/install.sh
   ```

   It makes `~/.config/hypr/hyprland.lua` load this repo, links `~/.config/swaync`, and lists any missing program. Files it replaces are kept as `*.bak-<date>`.

3. Set your monitor in `hyprland/hyprland.lua`. Mine is `eDP-1`; list yours with `hyprctl monitors`.

4. Log out and back in.

`.gitconfig` and `.bash_aliases` are not installed. `.gitconfig` has my name and email, so don't copy it as it is.

### By hand

```bash
mkdir -p ~/.config/hypr
echo 'require(os.getenv("HOME") .. "/.dotfiles/hyprland/hyprland")' > ~/.config/hypr/hyprland.lua
ln -s ~/.dotfiles/swaync ~/.config/swaync
```

### Update

```bash
git -C ~/.dotfiles pull && hyprctl reload
```

Then press `SUPER + ALT + W` to restart the bar.

## Daily use

`SUPER` is the Windows key. If you only learn five:

| Keys | What happens |
| --- | --- |
| `SUPER + SPACE` | Open any app: type its name, press `Enter` |
| `SUPER + Q` | Open a terminal |
| `SUPER + SHIFT + X` | Close the current window |
| `SUPER + 1..0` | Change workspace |
| `SUPER + ESCAPE` | Suspend, log out, reboot or power off |

### Windows

Windows tile by themselves: open a second one and the screen splits.

1. Focus a window by moving the mouse over it, or with `SUPER + CTRL + arrows`.
2. Swap it to another side with `SUPER + SHIFT + arrows`.
3. Resize it with `SUPER + arrows`, or drag with `SUPER + right mouse`.
4. Fill the screen with `SUPER + F`. Press it again to go back.
5. Make it float with `SUPER + V`, then drag it with `SUPER + left mouse`. `SUPER + SHIFT + V` keeps it visible on every workspace.

### Workspaces

Think of them as separate desktops, for example 1 for the browser, 2 for code and 3 for chat.

- Go to one with `SUPER + 2`. Send the current window there with `SUPER + SHIFT + 2`.
- Move between open ones with a three finger swipe or `SUPER + scroll`.
- Keep something at hand, like music, in a scratchpad: send it with ``SUPER + SHIFT + ` ``, then show or hide it with ``SUPER + ` ``.

### Common tasks

| I want to | Do this |
| --- | --- |
| Connect to Wi-Fi | `SUPER + M`, then *Activate a connection* |
| Open my files | `SUPER + W` |
| Take a screenshot | `SUPER + S` and select an area, or `SUPER + SHIFT + S` for the whole screen |
| Copy / paste in the terminal | `CTRL + SHIFT + C` / `CTRL + SHIFT + V` |
| Change the volume | `SUPER + F7 / F8`, or scroll on `[VOL]` in the bar |
| Change the brightness | `SUPER + F2 / F3` |
| Read notifications | Click `[N]` in the bar. Right click it for do not disturb |
| See the full date | Click the clock |
| Pause / skip music | Click / right click the song in the bar |
| Pick a color from the screen | `SUPER + H`, the code is copied |

### Terminal commands

| Command | What it does |
| --- | --- |
| `sudo pacman -Syu` | Update the system |
| `sudo pacman -S name` / `sudo pacman -Rns name` | Install / remove a program |
| `pacman -Ss word` | Search for a program |
| `hyprctl reload` | Reload the Hyprland config (it also reloads when you save a file) |
| `hyprctl configerrors` | Show what is wrong in the config |

### If something breaks

- **The bar is gone or frozen:** `SUPER + ALT + W`.
- **A window does not close:** run `hyprctl kill` in a terminal and click the window.
- **The desktop does not respond:** `CTRL + ALT + F3` opens a text console. Log in and run `systemctl reboot`.

## All key binds

| Keys | Action |
| --- | --- |
| `SUPER + Q` / `SUPER + SHIFT + Q` | kitty / gnome-terminal |
| `SUPER + E` | Neovim |
| `SUPER + W` | File manager |
| `SUPER + SPACE` | App launcher |
| `SUPER + ESCAPE` | Power menu (suspend, log out, reboot, power off) |
| `SUPER + M` | Network manager |
| `SUPER + H` | Color picker |
| `SUPER + S` / `SUPER + SHIFT + S` | Screenshot of a region / the screen, saved to `~/Pictures/Screenshots` |
| `SUPER + SHIFT + X` | Close window |
| `SUPER + F` | Fullscreen |
| `SUPER + V` | Toggle floating |
| `SUPER + SHIFT + V` / `SUPER + SHIFT + C` | Pin / center a floating window |
| `ALT + TAB` | Next window |
| `SUPER + arrows` | Resize window |
| `SUPER + SHIFT + arrows` | Move window |
| `SUPER + CTRL + arrows` | Move focus |
| `SUPER + left / right mouse` | Drag to move / resize |
| `SUPER + 1..0` | Go to workspace 1 to 10 |
| `SUPER + SHIFT + 1..0` | Move window to workspace 1 to 10 |
| `SUPER + scroll`, three finger swipe | Previous / next workspace |
| `` SUPER + ` ``, `SUPER + F1` | Toggle the scratchpads (add `SHIFT` to send a window there) |
| `SUPER + F2 / F3` | Brightness down / up |
| `SUPER + F6 / F7 / F8` | Mute / volume down / volume up |
| `SUPER + ALT + W` | Restart the normal bar and reload notifications |
| `SUPER + SHIFT + W` | Switch to the music (Cava) bar. `SUPER + ALT + W` goes back. It also shows `lumi` if `~/.cargo/bin/lumi` exists |

The keyboard's own volume, brightness and media keys work too.

## What is where

| Path | What it does |
| --- | --- |
| `hyprland/hyprland.lua` | Entry point and monitors |
| `hyprland/defaultPrograms.lua` | Terminal, editor, launcher, file manager |
| `hyprland/keyBinds.lua` | Key binds |
| `hyprland/look.lua` | Gaps, borders, blur, animations |
| `hyprland/input.lua` | Keyboard, touchpad, gestures |
| `hyprland/rules.lua` | Window and layer rules |
| `hyprland/startUpApps.lua` | Apps started at login |
| `hyprland/hyprpaper.conf` | Wallpaper |
| `hyprland/scripts/` | Bar and power menu scripts |
| `waybar/`, `swaync/`, `rofi/`, `kitty/`, `fastfetch/` | One folder per program |

## Customize

**Wallpaper.** Change `path` in `hyprland/hyprpaper.conf`. To try one without logging out:

```bash
hyprctl hyprpaper wallpaper ', ~/Pictures/my-wallpaper.png, cover'
```

The black hole is ray-traced in ASCII by `wallpapers/blackhole.py`. Edit the colors, tilt or size at the top, then render it (needs `python` and `librsvg`):

```bash
cd ~/.dotfiles/wallpapers
./blackhole.py > /tmp/blackhole.svg && rsvg-convert -w 2732 -h 1536 /tmp/blackhole.svg -o blackhole.png
```

**fastfetch.** Run it with this config:

```bash
fastfetch -c ~/.dotfiles/fastfetch/config.jsonc
```

## Troubleshooting

- **None of this loads:** `~/.config/hypr/hyprland.lua` was probably regenerated by Hyprland. Run `install.sh` again.
- **Something in the config is wrong:** `hyprctl configerrors` shows the file and line.
- **Boxes instead of icons:** install `ttf-jetbrains-mono-nerd`, then reopen the app.

## Extras

- [NvChad](https://nvchad.com/), a preconfigured Neovim setup
