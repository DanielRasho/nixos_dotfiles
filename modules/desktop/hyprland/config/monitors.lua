-- Screen arrangement, the same as qtile's scripts/scripScreen.sh:
--
--   +----------+--------------------+
--   |  eDP-1   |      HDMI-A-1      |
--   | (laptop) |    (ultrawide)     |
--   +----------+---+----------+-----+
--                  |   DP-1   |
--                  +----------+
--
-- Wayland names the HDMI port "HDMI-A-1" (xrandr called it "HDMI-1").
-- Run `hyprctl monitors` to see the names and modes Hyprland finds.
-- Hyprland handles plugging and unplugging by itself: a monitor that isn't
-- connected is skipped, so this replaces the qtile screen scripts.

hl.monitor({ output = "eDP-1",    mode = "preferred", position = "0x0",       scale = 1 })
hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "1920x0",    scale = 1 })
hl.monitor({ output = "DP-1",     mode = "preferred", position = "2240x1080", scale = 1.4 })

-- Any other monitor: native resolution, placed automatically.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- The workspace each screen starts on. Without one, a screen that comes up
-- takes the first unused number, and as 1-5 always exist that's a stray 6.
-- This also ties each workspace to its screen: a config reload moves it
-- back there, and while that screen is unplugged it only exists once you
-- go to it.
hl.workspace_rule({ workspace = "1", monitor = "eDP-1",    default = true })
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1", default = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1",     default = true })
