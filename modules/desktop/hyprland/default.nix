# Hyprland (Wayland session), built to work like the qtile setup in
# ../qtile: same keys, workspaces, layouts and bar, plus Hyprland's
# animations, blur and a notification center (swaync).
#
# Pick "Hyprland" in SDDM's session menu to use it; qtile and Plasma stay
# available.
#
#   ./config/*.lua  Hyprland config, linked to ~/.config/hypr/
#                   (hyprland.lua loads the others).
#   ./home.nix      Home Manager side: links the Lua files, generates
#                   ~/.config/hypr/nix.lua (theme colors, store paths).
#   ./waybar.nix    The bar (qtile's powerline bar).
#   ./swaync.nix    Notifications and notification center.
#   ./theme.nix     Colors, read from qtile's theme (qtile/config/config.json).
#
# After editing, rebuild. Hyprland reloads its config by itself when the
# files change (or press mod+ctrl+r).
{ pkgs, ... }:

{
  programs.hyprland.enable = true;

  # The Home Manager part (config files, bar, notification center).
  home-manager.users.smaug.imports = [ ./home.nix ];

  # Font used by the bar and workspace icons.
  fonts.packages = [ pkgs.nerd-fonts.mononoki ];

  # Automounting for udiskie.
  services.udisks2.enable = true;

  # Programs this desktop needs to run.
  environment.systemPackages = with pkgs; [
    # keybindings
    kitty
    kdePackages.dolphin
    pavucontrol
    pulseaudio # only for `pactl` (volume keys); sound still runs on PipeWire
    brightnessctl
    hyprsunset # night light (replaces redshift)

    # screenshots (replaces flameshot): select an area, then annotate it
    grim
    slurp
    swappy
    wl-clipboard

    # notifications
    swaynotificationcenter
    libnotify

    # autostart
    hyprpolkitagent # password prompts for apps that need root
    networkmanagerapplet
    udiskie

    # wallpaper: waypaper drives awww (animated wallpaper transitions)
    waypaper
    awww
  ];
}
