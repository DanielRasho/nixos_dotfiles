-- Look and feel: borders, gaps, rounding, blur, shadows, animations, input.

local colors = require("nix").colors

local function rgb(hex) return "rgb(" .. hex .. ")" end

-- Programs started by Hyprland: make Electron apps (VS Code, Discord,
-- Obsidian) run natively on Wayland instead of through XWayland.
hl.env("NIXOS_OZONE_WL", "1")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
    general = {
        -- qtile: margin = 10 around every window
        gaps_in  = 5,
        gaps_out = 15,

        -- qtile: border_width = 3, border_focus = theme "focus"
        border_size = 3,
        col = {
            active_border   = { colors = { rgb(colors.focus) }, angle = 45 },
            inactive_border = rgb(colors.grey),
        },

        -- Default layout of every workspace; layouts.lua cycles it per workspace.
        layout = "master",

        resize_on_border = true,
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 3,
            color        = "rgba(0000008c)",
        },

        -- Frosted glass behind transparent windows, the bar, rofi and
        -- notifications (kitty opts out in rules.lua).
        blur = {
            enabled  = true,
            size     = 6,
            passes   = 2,
            vibrancy = 0.17,
        },
    },

    -- qtile MonadTall: master on the left, new windows go to the stack.
    master = {
        new_status  = "slave",
        mfact       = 0.5,
        orientation = "left",
    },

    -- qtile Bsp
    dwindle = {
        preserve_split = true,
    },

    misc = {
        -- awww draws the wallpaper; hide Hyprland's own.
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        disable_splash_rendering = true,
        -- Clicking a link focuses the browser only if you ask for it
        -- (qtile: focus_on_window_activation = 'urgent').
        focus_on_activate = false,
    },

    input = {
        -- mod+shift+o switches between these (qtile: scripts/chlan.sh)
        kb_layout = "us,es",

        -- qtile: follow_mouse_focus = True
        follow_mouse = 1,

        touchpad = {
            natural_scroll = false,
        },
    },

    -- Swiping past the last workspace would make a new one (6, 7, ...);
    -- keep the swipe to workspaces 1-5.
    gestures = {
        workspace_swipe_create_new = false,
    },
})

-- Three-finger swipe on the touchpad to change workspace.
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})


-----------------------
---- ANIMATIONS -------
-----------------------
-- See https://wiki.hypr.land/configuring/core/animations/
-- speed is in tenths of a second (lower = faster).

hl.config({ animations = { enabled = true } })

hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",       { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear", { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",        { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

-- A spring: windows overshoot a little and settle.
hl.curve("easy", { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, spring = "easy" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  spring = "easy",         style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
-- Workspaces slide sideways when you switch.
hl.animation({ leaf = "workspaces",    enabled = true, speed = 3,    bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })
