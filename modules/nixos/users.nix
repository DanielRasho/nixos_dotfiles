{ pkgs, ... }:

{
  users.users.smaug = {
    isNormalUser = true;
    description = "smaug";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
    ];
    # MINIMAL PACKAGES THIS USER WILL REQUIRE
    packages = with pkgs; [
      kdePackages.kate
      kdePackages.filelight
      vscode
      lazygit
    ];
    shell = pkgs.zsh;
  };

  # Required to use zsh as a login shell (adds it to /etc/shells).
  programs.zsh.enable = true;
  # Lets zsh complete commands of system-wide packages.
  environment.pathsToLink = [ "/share/zsh" ];
}
