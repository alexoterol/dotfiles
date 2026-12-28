-- Keyboard, mouse and touchpad

hl.config({
    input = {
        kb_layout    = "us",
        follow_mouse = 1,
        touchpad     = { natural_scroll = false },
    },
})

-- Three finger swipe between workspaces
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
