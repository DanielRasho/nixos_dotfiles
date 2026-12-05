# smaug's home on this machine. The program configs live in
# modules/home_manager; this file only says who the user is.
{ config, pkgs, ... }:

{
  imports = [ 
    ../../modules/home_manager/kitty.nix
    ../../modules/home_manager/nvim.nix
    ../../modules/home_manager/picom.nix
    ../../modules/home_manager/rofi.nix
    ../../modules/home_manager/starship.nix
    ../../modules/home_manager/zen-browser.nix
    ../../modules/home_manager/zsh.nix
    ../../modules/home_manager/ssh.nix
    ../../modules/home_manager/git.nix
    ../../modules/home_manager/discord.nix
  ];

  home = {
    username = "smaug";
    homeDirectory = "/home/smaug";
    # Like system.stateVersion: the Home Manager release you started with.
    # Never change it.
    stateVersion = "26.11";
  };

  fonts.fontconfig.enable = true;

  # Simple packages that do not require configuration
  programs = {
    obs-studio.enable = true;
    dbeaver.enable = true;
    obsidian.enable = true;
  };

  home.packages = with pkgs; [
    datagrip
  ];
}
