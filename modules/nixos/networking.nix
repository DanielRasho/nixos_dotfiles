{ ... }:

{
  networking.hostName = "toaster";

  networking.networkmanager.enable = true;

  services.openssh = { 
    enable = true;

  };
  
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
