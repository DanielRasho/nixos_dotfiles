-- Window and layer rules. See https://wiki.hypr.land/configuring/core/rules/

------------ Floating windows (qtile: floating_layout in layouts.py) ------------
-- Dialogs and popups float on their own; these are the extra ones from qtile.

local float_classes = {
    "confirmreset",
    "makebranch",
    "maketag",
    "ssh-askpass",
    "xsane",
}

local float_titles = {
    "branchdialog",
    "pinentry",
    "Greenfoot:  Method Result",
    "Greenfoot:  Method Call",
}

for _, class in ipairs(float_classes) do
    hl.window_rule({ name = "float-" .. class, match = { class = "^" .. class .. "$" }, float = true })
end

for _, title in ipairs(float_titles) do
    hl.window_rule({ name = "float-" .. title, match = { title = "^" .. title .. "$" }, float = true })
end

------------ Defaults from Hyprland's example config ------------

-- Ignore apps asking to be maximized (they'd cover the tiling layout).
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

------------ Terminal ------------
-- kitty is see-through (80% opaque); show what's behind it sharp, not blurred.

hl.window_rule({ name = "no-blur-kitty", match = { class = "^kitty$" }, no_blur = true })

------------ Bar, launcher and notifications ------------
-- Blur what's behind them; ignore_alpha skips fully transparent pixels
-- (the gaps around the bar, the shadows of notifications).

hl.layer_rule({ name = "blur-waybar", match = { namespace = "^waybar$" }, blur = true, ignore_alpha = 0.2 })

hl.layer_rule({ name = "blur-rofi", match = { namespace = "^rofi$" }, blur = true, ignore_alpha = 0.2, animation = "popin 90%" })

hl.layer_rule({
    name  = "swaync-center",
    match = { namespace = "^swaync-control-center$" },
    blur  = true,
    ignore_alpha = 0.3,
    animation = "slide right",
})

hl.layer_rule({
    name  = "swaync-popups",
    match = { namespace = "^swaync-notification-window$" },
    blur  = true,
    ignore_alpha = 0.3,
    animation = "slide right",
})
