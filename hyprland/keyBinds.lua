-- Key binds

local apps = require(os.getenv("HOME") .. "/.dotfiles/hyprland/defaultPrograms")
local mod  = "SUPER + "
local dsp  = hl.dsp
local run  = dsp.exec_cmd

local locked = { locked = true }
local held   = { locked = true, repeating = true }

-- Bars
hl.bind(mod .. "ALT + W",   run(apps.scripts .. "waybarRestart.sh"))
hl.bind(mod .. "SHIFT + W", run(apps.scripts .. "waybarLumi.sh"))

-- Screenshots
hl.bind(mod .. "S",         run("hyprshot -o ~/Pictures/Screenshots -m region"), locked)
hl.bind(mod .. "SHIFT + S", run("hyprshot -o ~/Pictures/Screenshots -m output -z"), locked)

-- Programs
hl.bind(mod .. "E",         run(apps.editor))
hl.bind(mod .. "Q",         run(apps.terminal))
hl.bind(mod .. "SHIFT + Q", run(apps.terminal2))
hl.bind(mod .. "W",         run(apps.fileManager))
hl.bind(mod .. "H",         run("hyprpicker -a"))
hl.bind(mod .. "M",         run(apps.terminal .. " nmtui")) -- Network manager
hl.bind(mod .. "SPACE",     run(apps.menu .. " -show drun")) -- App picker
hl.bind(mod .. "ESCAPE",    run(apps.scripts .. "powerMenu.sh"))

-- Windows
hl.bind(mod .. "F",         dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mod .. "V",         dsp.window.float({ action = "toggle" }))
hl.bind(mod .. "SHIFT + V", dsp.window.pin()) -- Pin floating window to the screen
hl.bind(mod .. "SHIFT + X", dsp.window.close())
hl.bind(mod .. "SHIFT + C", dsp.window.center())

hl.bind("ALT + TAB", function()
    hl.dispatch(dsp.window.cycle_next())
    hl.dispatch(dsp.window.alter_zorder({ mode = "top" }))
end)

-- Volume and brightness, on SUPER + F-keys and on the media keys
local volumeUp       = run("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+")
local volumeDown     = run("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")
local volumeMute     = run("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
local brightnessUp   = run("brightnessctl s +5%")
local brightnessDown = run("brightnessctl s 5%-")

hl.bind(mod .. "F8", volumeUp, held)
hl.bind(mod .. "F7", volumeDown, held)
hl.bind(mod .. "F6", volumeMute, locked)
hl.bind(mod .. "F3", brightnessUp, held)
hl.bind(mod .. "F2", brightnessDown, held)

hl.bind("XF86AudioRaiseVolume",  volumeUp, held)
hl.bind("XF86AudioLowerVolume",  volumeDown, held)
hl.bind("XF86AudioMute",         volumeMute, locked)
hl.bind("XF86MonBrightnessUp",   brightnessUp, held)
hl.bind("XF86MonBrightnessDown", brightnessDown, held)
hl.bind("XF86AudioPlay",         run("playerctl play-pause"), locked)
hl.bind("XF86AudioNext",         run("playerctl next"), locked)
hl.bind("XF86AudioPrev",         run("playerctl previous"), locked)

-- Workspaces 1-10 (0 is 10): go to, or SHIFT to move the active window there
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mod .. key,               dsp.focus({ workspace = i }))
    hl.bind(mod .. "SHIFT + " .. key, dsp.window.move({ workspace = i }))
end

hl.bind(mod .. "mouse_down", dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. "mouse_up",   dsp.focus({ workspace = "e-1" }))

-- Special workspaces (scratchpads): code:49 is `, code:67 is F1
for key, name in pairs({ ["code:49"] = "overview", ["code:67"] = "running" }) do
    hl.bind(mod .. key,               dsp.workspace.toggle_special(name))
    hl.bind(mod .. "SHIFT + " .. key, dsp.window.move({ workspace = "special:" .. name }))
end

-- Drag to move / resize
hl.bind(mod .. "mouse:272", dsp.window.drag(),   { mouse = true })
hl.bind(mod .. "mouse:273", dsp.window.resize(), { mouse = true })

-- Arrows: resize, SHIFT to move the window, CTRL to move the focus
local arrows = { right = { 40, 0 }, left = { -20, 0 }, up = { 0, -20 }, down = { 0, 40 } }
for key, by in pairs(arrows) do
    hl.bind(mod .. key,               dsp.window.resize({ x = by[1], y = by[2], relative = true }), { repeating = true })
    hl.bind(mod .. "SHIFT + " .. key, dsp.window.move({ direction = key }))
    hl.bind(mod .. "CTRL + " .. key,  dsp.focus({ direction = key }))
end
