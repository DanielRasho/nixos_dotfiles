# picom compositor, translated from ~/rayo/stow/picom/picom.conf.
# Home Manager generates ~/.config/picom/picom.conf from this.
#
# this module SHOULD be started by the required desktop manager. For example, qtile's autostart.sh
# (`picom &`), not by Home Manager.
{ lib, ... }:

{
  services.picom = {
    enable = true;

    backend = "glx";
    vSync = true;

    # Shadows
    shadow = true;
    shadowOpacity = 0.75;
    shadowOffsets = [
      (-7)
      (-7)
    ];
    shadowExclude = [
      "name = 'Notification'"
      "class_g = 'Conky'"
      "class_g ?= 'Notify-osd'"
      "class_g = 'Cairo-clock'"
      "_GTK_FRAME_EXTENTS@"
    ];

    # Fading: [ fade-in-step fade-out-step ]
    fade = true;
    fadeSteps = [
      0.03
      0.03
    ];

    # Per window type
    wintypes = {
      tooltip = {
        fade = true;
        shadow = true;
        opacity = 1.0;
        focus = true;
        full-shadow = false;
      };
      dock.shadow = false;
      dnd.shadow = false;
      popup_menu = {
        opacity = 1.0;
        fade = false;
      };
      dropdown_menu.opacity = 1.0;
    };

    # Options without a dedicated Home Manager setting.
    settings = {
      # Rounded corners
      corner-radius = 10;
      round-borders = 1;
      rounded-corners-exclude = [ "class_g='Rofi'" ];
      detect-rounded-corners = true;

      shadow-radius = 7;

      # Opacity
      frame-opacity = 0.7;
      inactive-opacity-override = false;
      focus-exclude = [ "class_g = 'Cairo-clock'" ];

      # Blur
      blur-kern = "3x3box";
      blur-background-exclude = [
        "window_type = 'dock'"
        "window_type = 'desktop'"
        "_GTK_FRAME_EXTENTS@"
      ];

      # General
      mark-wmwin-focused = true;
      mark-ovredir-focused = true;
      detect-client-opacity = true;
      detect-transient = true;
      detect-client-leader = true;
      use-damage = true;
      log-level = "warn";
    };
  };

  # Keep the config file, but don't start picom automatically.
  systemd.user.services.picom.Install.WantedBy = lib.mkForce [ ];
}
