{ config, pkgs, lib, ... }:

{
  options = {
  };

  config = {
    virtualisation.docker.enable = true;
    virtualisation.docker.enableOnBoot = true;

    # rootless
    # virtualisation.docker.rootless = true;
    # virtualisation.docker.rootlessUser = myUser;

    # Docker con nvidia 
    # virtualisation.docker.enableNvidia = true;

    environment.systemPackages = with pkgs; [
      docker             
    ];
  };
}