-- Programs started with the session (qtile: autostart.sh).

local nix = require("nix")

hl.on("hyprland.start", function()
    -- Bar (waybar.nix) and notifications / notification center (swaync.nix)
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")

    -- Password prompts for apps that need root
    hl.exec_cmd(nix.polkit_agent)

    -- Network manager applet (shows in the bar's tray)
    hl.exec_cmd("nm-applet --indicator")

    -- Automounting disks. udiskie's tray icon doesn't work on Wayland here;
    -- it still mounts and sends a notification.
    hl.exec_cmd("udiskie --no-tray")

    -- Wallpaper: the last one picked in waypaper, drawn by awww.
    -- In the waypaper window, pick "awww" as the backend.
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 1 && waypaper --backend awww --restore")

    -- Setting up right brightness
    hl.exec_cmd("brightnessctl set 45")

    -- Battery and volume (qtile: cbatticon, volumeicon) are waybar modules now.
end)
