# Qtile window manager (X11 session), with the config in ./config.
#
# The ./config folder is linked to /etc/xdg/qtile, where qtile looks when
# ~/.config/qtile/config.py doesn't exist. Edit the files here, rebuild,
# then reload qtile with mod+ctrl+r.
{ pkgs, ... }:

{
  services.xserver.enable = true;

  services.xserver.windowManager.qtile = {
    enable = true;
    # Needed by settings/widgets.py (qtile_extras widgets and decorations).
    extraPackages = python3Packages: [ python3Packages.qtile-extras ];
  };

  environment.etc."xdg/qtile".source = ./config;

  # dunst reads /etc/xdg/dunst/dunstrc; anything not set here keeps its default.
  environment.etc."xdg/dunst/dunstrc".text = ''
    [global]
        # How many old notifications to keep (default 20)
        history_length = 100
  '';

  # Font used by the bar and group icons.
  fonts.packages = [ pkgs.nerd-fonts.mononoki ];

  # Automounting for udiskie.
  services.udisks2.enable = true;

  # Programs this desktop environment needs to run.
  environment.systemPackages = with pkgs; [
    # keybindings
    rofi
    kitty
    redshift
    flameshot
    kdePackages.dolphin
    pavucontrol
    pulseaudio # only for `pactl` (volume keys); sound still runs on PipeWire
    brightnessctl
    setxkbmap

    # notifications (scripts/notifications.sh needs jq and notify-send)
    jq
    libnotify

    # autostart
    dunst
    picom
    cbatticon
    volumeicon
    udiskie
    networkmanagerapplet

    # monitor detection and screen scripts
    arandr
    xrandr

    # wallpaper manager
    waypaper
    feh
  ];
}
