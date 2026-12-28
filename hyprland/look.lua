-- Look and feel: gruvbox, sharp corners

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
    general = {
        gaps_in     = 4,
        gaps_out    = 8,
        border_size = 2,
        layout      = "dwindle",
        col = {
            active_border   = { colors = { "rgba(fe8019ff)", "rgba(fabd2fff)" }, angle = 45 },
            inactive_border = "rgba(3c3836cc)",
        },
    },

    decoration = {
        rounding     = 0,
        dim_inactive = true,
        dim_strength = 0.12,
        dim_special  = 0.4,

        shadow = {
            enabled      = true,
            range        = 14,
            render_power = 3,
            color        = "rgba(00000088)",
        },

        blur = {
            enabled  = true,
            size     = 5,
            passes   = 2,
            noise    = 0.02,
            vibrancy = 0.17,
        },
    },

    dwindle = { preserve_split = true },

    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        force_default_wallpaper  = 0,
        background_color         = "rgb(1d2021)",
    },
})

-- Animations: quick, with a small settle at the end
hl.curve("snap",   { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("settle", { type = "spring", mass = 1, stiffness = 240, damping = 25 })

hl.animation({ leaf = "windows",          enabled = true, speed = 4,   spring = "settle" })
hl.animation({ leaf = "windowsIn",        enabled = true, speed = 4,   spring = "settle", style = "popin 85%" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 1.5, bezier = "linear", style = "popin 85%" })
hl.animation({ leaf = "border",           enabled = true, speed = 4,   bezier = "snap" })
hl.animation({ leaf = "fade",             enabled = true, speed = 2.5, bezier = "snap" })
hl.animation({ leaf = "layers",           enabled = true, speed = 3,   bezier = "snap",   style = "fade" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 3.5, bezier = "snap",   style = "slidefade 20%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3.5, bezier = "snap",   style = "slidevert" })
