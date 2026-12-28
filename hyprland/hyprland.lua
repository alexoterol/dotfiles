-- Root Hyprland config (Lua, written for Hyprland 0.57)
-- Loaded from ~/.config/hypr/hyprland.lua, see README.md

local dir = os.getenv("HOME") .. "/.dotfiles/hyprland/"

-- Space for the bar (8 margin + 34 height). Held here instead of by waybar, so
-- windows stay still while the bar restarts.
local bar = { top = 42, right = 0, bottom = 0, left = 0 }

-- Monitor
hl.monitor({ output = "eDP-1", mode = "preferred", position = "auto", scale = 1, reserved = bar })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto", reserved = bar }) -- anything plugged in

-- Each file is its own scope: an error in one does not stop the others
require(dir .. "startUpApps")
require(dir .. "look")
require(dir .. "input")
require(dir .. "rules")
require(dir .. "keyBinds")
