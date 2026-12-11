# Everything specific to THIS machine: hardware, bootloader, hostname,
# and which shared modules it uses.
{ inputs, ... }:

{
  imports = [
    inputs.home-manager.nixosModules.home-manager
    ./hardware-configuration.nix

    ../../modules/nixos/boot_loader.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/locale.nix
    ../../modules/nixos/networking.nix
    ../../modules/nixos/audio.nix

    ../../modules/nixos/docker.nix

    ../../modules/desktop/kde
    ../../modules/desktop/qtile
    ../../modules/desktop/hyprland

    ../../modules/nixos/packages.nix
  ];

  # ==============
  # CLOCK
  # ==============
  time.timeZone = "America/Guatemala";
  time.hardwareClockInLocalTime = true;

  services.printing.enable = true;
  system.stateVersion = "26.11"; # The release this machine was first installed with. Never change it.
  
  # ==============
  # NIX OPTIONS
  # ==============
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;
  programs.nix-ld.enable = true; # Run unpatched dynamic binaries (e.g. prebuilt tools, VS Code extensions).
  
  # Generations cleanup
  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep 3 --keep-since 4d";
    flake = "/home/smaug/nixos-config";
  };

  # ==============
  # HOME MANAGER
  # ==============
  home-manager = {
    useGlobalPkgs = true;     # Use the system's nixpkgs (same version, and allowUnfree applies).
    useUserPackages = true;   # Install home.packages to /etc/profiles/per-user/<user>.
    # If a file Home Manager wants to create already exists, rename it to
    # <file>.hm-backup instead of failing the rebuild.
    backupFileExtension = "hm-backup";
    extraSpecialArgs = { inherit inputs; }; # Makes `inputs` available in home modules: { inputs, ... }:
    
    users = { # main config file for each user
      smaug = import ./home.nix;
    };
  };
  
}
