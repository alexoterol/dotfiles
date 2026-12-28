-- Window and layer rules

-- Blur behind the translucent bar, launcher and notifications
for _, namespace in ipairs({ "waybar", "rofi", "swaync-control-center", "swaync-notification-window" }) do
    hl.layer_rule({
        name         = "blur-" .. namespace,
        match        = { namespace = "^" .. namespace .. "$" },
        blur         = true,
        ignore_alpha = 0.3,
    })
end

-- Small utilities float
hl.window_rule({
    name   = "float-utilities",
    match  = { class = "^(org.pulseaudio.pavucontrol|com.github.hluk.copyq|hyprland-run)$" },
    float  = true,
    center = true,
})

hl.window_rule({
    name  = "picture-in-picture",
    match = { title = "^([Pp]icture[- ]in[- ][Pp]icture)$" },
    float = true,
    pin   = true,
})

-- Ignore maximize requests from apps
hl.window_rule({
    name           = "suppress-maximize",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix dragging issues with XWayland
hl.window_rule({
    name     = "fix-xwayland-drags",
    match    = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
    no_focus = true,
})
