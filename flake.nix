{
  description = "smaug's NixOS configuration";

  inputs = {
    # Matches the release the system was installed with (26.11).
    # Switch to "github:NixOS/nixpkgs/nixos-unstable" for rolling updates.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Manages your home folder (dotfiles, user packages). Its release branch
    # must match nixpkgs; "follows" makes it use our nixpkgs instead of its own.
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Neovim configured in Nix (options, keymaps, plugins, LSP).
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Zen browser (not in nixpkgs), with a Home Manager module.
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    {
      # One entry per machine. The attribute name ("toaster") is what you pass
      # to `nixos-rebuild --flake .#toaster`; it defaults to the hostname.
      nixosConfigurations.toaster = nixpkgs.lib.nixosSystem {
        # Makes `inputs` available as a module argument: { inputs, ... }:
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/toaster/configuration.nix
        ];
      };
    };
}
