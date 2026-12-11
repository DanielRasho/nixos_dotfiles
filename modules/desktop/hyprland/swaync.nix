# Notifications and notification center: SwayNotificationCenter (swaync).
# Replaces dunst + scripts/notifications.sh from the qtile setup.
#
#   mod+n           open/close the notification center (history, do not
#                   disturb, media player, volume and brightness sliders)
#   mod+shift+n     toggle do not disturb
#   mod+ctrl+n      dismiss the popups on screen (they stay in the center)
#   bar bell        left click: open; right click: clear all;
#                   middle click: do not disturb
#
# Hyprland starts it (config/autostart.lua), so it doesn't run in Plasma or
# qtile. After a rebuild, `swaync-client -R -rs` reloads config and style.
{ pkgs, ... }:

let
  c = import ./theme.nix;
  swaync = pkgs.swaynotificationcenter;
in
{
  xdg.configFile."swaync/config.json".text = builtins.toJSON {
    "$schema" = "${swaync}/etc/xdg/swaync/configSchema.json";

    positionX = "right";
    positionY = "top";
    layer = "overlay";
    control-center-layer = "top";
    layer-shell = true;
    cssPriority = "user";

    # Line the panel up under the bar (bar: 10px from the top, 40px tall).
    control-center-margin-top = 10;
    control-center-margin-bottom = 15;
    control-center-margin-right = 15;
    control-center-width = 450;
    fit-to-screen = true;

    notification-window-width = 420;
    notification-icon-size = 48;
    notification-body-image-height = 100;
    notification-body-image-width = 200;

    # Seconds before a popup goes away (critical ones stay).
    timeout = 8;
    timeout-low = 4;
    timeout-critical = 0;

    transition-time = 250;
    relative-timestamps = true;
    notification-grouping = true;
    keyboard-shortcuts = true;
    image-visibility = "when-available";
    hide-on-clear = false;
    hide-on-action = true;
    text-empty = "No notifications";

    widgets = [
      "title"
      "dnd"
      "mpris"
      "volume"
      "backlight"
      "notifications"
    ];

    widget-config = {
      title = {
        text = "Notifications";
        clear-all-button = true;
        button-text = "Clear all";
      };
      dnd.text = "Do not disturb";
      mpris = {
        autohide = true;
        show-album-art = "when-available";
      };
      volume.label = "󰕾";
      backlight = {
        label = "󰃟";
        device = "amdgpu_bl1"; # ls /sys/class/backlight
      };
    };
  };

  # swaync's own stylesheet, with the colors swapped for the theme's.
  xdg.configFile."swaync/style.css".text = ''
    @import url("file://${swaync}/etc/xdg/swaync/style.css");

    :root {
      --cc-bg: alpha(#${c.dark}, 0.85);
      --noti-border-color: alpha(#${c.light}, 0.08);
      --noti-bg-darker: #${c.dark};
      --noti-bg-hover: alpha(#${c.grey}, 0.9);
      --noti-bg-focus: alpha(#${c.grey}, 0.6);
      --noti-close-bg: alpha(#${c.light}, 0.1);
      --noti-close-bg-hover: alpha(#${c.light}, 0.2);
      --text-color: #${c.light};
      --text-color-disabled: #${c.inactive};
      --bg-selected: #${c.focus};
      --border-radius: 10px;
    }

    * {
      font-family: "Mononoki Nerd Font";
    }

    /* Popups and the cards in the center */
    .notification-row .notification-background .notification {
      background: alpha(#${c.dark}, 0.88);
      border: 1px solid alpha(#${c.light}, 0.08);
      border-left: 4px solid #${c.focus};
    }

    .notification-row .notification-background .notification.critical {
      border-left-color: #${c.urgent};
    }

    .control-center {
      border: 2px solid #${c.focus};
    }

    .widget-title > button {
      background: #${c.color1};
      color: #${c.text};
      font-weight: bold;
    }

    .widget-title > button:hover {
      background: #${c.color2};
    }

    .widget-dnd switch:checked {
      background: #${c.focus};
    }

    .widget-volume, .widget-backlight, .widget-mpris {
      background: alpha(#${c.grey}, 0.6);
    }

    .widget-volume > box > label, .widget-backlight > label {
      font-size: 18px;
      margin-right: 8px;
    }

    highlight {
      background: #${c.focus};
    }
  '';
}
