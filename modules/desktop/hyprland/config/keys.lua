-- Keybindings, the same as qtile's settings/keys.py, groups.py and mouse.py.
-- See https://wiki.hypr.land/configuring/core/binds/

local layouts = require("layouts")

local mod = "SUPER"

local function key(mods, k, action, opts)
    local combo = (mods ~= "" and (mods .. " + ") or "") .. k
    hl.bind(combo, action, opts)
end

local function spawn(cmd) return hl.dsp.exec_cmd(cmd) end

local M   = mod
local MS  = mod .. " + SHIFT"
local MC  = mod .. " + CTRL"

------------ Window Configs ------------

-- Switch between windows
key(M, "j", hl.dsp.focus({ direction = "down" }))
key(M, "k", hl.dsp.focus({ direction = "up" }))
key(M, "h", hl.dsp.focus({ direction = "left" }))
key(M, "l", hl.dsp.focus({ direction = "right" }))

-- Change window sizes
key(MS, "l", layouts.resize(1))
key(MS, "h", layouts.resize(-1))

-- Toggle floating
key(MS, "f", hl.dsp.window.float({ action = "toggle" }))

-- Move windows up or down in the stack
key(MS, "j", hl.dsp.window.swap({ next = true }))
key(MS, "k", hl.dsp.window.swap({ prev = true }))

-- Cycle layouts (monadtall, monadwide, max, bsp) on this workspace
key(M,  "Tab", layouts.cycle(1))
key(MS, "Tab", layouts.cycle(-1))

-- Kill window
key(M, "w", hl.dsp.window.close())

-- Switch focus of monitors
key(M, "period", hl.dsp.focus({ monitor = "+1" }))
key(M, "comma",  hl.dsp.focus({ monitor = "-1" }))

-- Reload the config / quit Hyprland
key(MC, "r", hl.dsp.reload_config())
key(MC, "q", hl.dsp.exit())

------------ App Configs ------------

-- Menu
key(M, "m", spawn("rofi -show drun -show-icons"))

-- Window Nav
key(MS, "m", spawn("rofi -show window -show-icons"))

-- Browser
key(M, "b", spawn("firefox"))

-- Terminal
key(M, "Return", spawn("kitty"))

-- Night light (qtile: redshift -O 2400 / redshift -x)
key(M,  "r", spawn("pkill hyprsunset; hyprsunset -t 2400"))
key(MS, "r", spawn("pkill hyprsunset"))

-- Screenshot: select an area, then annotate/save/copy it in swappy
key("", "Print", spawn([[grim -g "$(slurp)" - | swappy -f -]]))

-- File Manager
key(M, "f", spawn("dolphin"))

-- Pulse Audio Manager
key(M, "p", spawn("pavucontrol"))

-- Change keyboard layout (us <-> es, see input.kb_layout in look.lua)
key(MS, "o", spawn("hyprctl switchxkblayout all next"))

-- Notifications (swaync)
key(M,  "n", spawn("swaync-client -t -sw"))        -- open/close the notification center
key(MS, "n", spawn("swaync-client -d -sw"))        -- toggle do not disturb
key(MC, "n", spawn("swaync-client --hide-all -sw")) -- dismiss the ones on screen (kept in the center)

------------ Hardware Configs ------------

-- locked: also works on the lock screen; repeating: repeats while held.
local hw = { locked = true, repeating = true }

-- Volume
key("", "XF86AudioLowerVolume", spawn("pactl set-sink-volume @DEFAULT_SINK@ -5%"), hw)
key("", "XF86AudioRaiseVolume", spawn("pactl set-sink-volume @DEFAULT_SINK@ +5%"), hw)
key("", "XF86AudioMute",        spawn("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true })

-- Brightness
key("", "XF86MonBrightnessUp",   spawn("brightnessctl set +5%"), hw)
key("", "XF86MonBrightnessDown", spawn("brightnessctl set 5%-"), hw)

------------ Workspaces (qtile groups) ------------

-- Workspaces 1-5 always exist (bar icons are in waybar.nix); 1-3 also
-- start on their own screen (monitors.lua).
for i = 1, 5 do
    hl.workspace_rule({ workspace = tostring(i), persistent = true })

    -- Show workspace N on the current monitor (like qtile's toscreen: if
    -- it's on another monitor, the two swap).
    key(M, tostring(i), hl.dsp.focus({ workspace = i, on_current_monitor = true }))
    -- Send the window to workspace N, staying here.
    key(MS, tostring(i), hl.dsp.window.move({ workspace = i, follow = false }))
end

-- mod + mouse wheel: previous/next workspace
key(M, "mouse_down", hl.dsp.focus({ workspace = "e+1" }))
key(M, "mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

------------ Mouse (qtile: mouse.py) ------------

-- mod + left drag: move; mod + right drag: resize; mod + middle: raise
key(M, "mouse:272", hl.dsp.window.drag(),   { mouse = true })
key(M, "mouse:273", hl.dsp.window.resize(), { mouse = true })
key(M, "mouse:274", hl.dsp.window.bring_to_top())
