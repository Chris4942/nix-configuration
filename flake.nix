{
  description = "Nixos config flake";

  inputs = {
    # If broken, use this command to force to a different commit in the `flake.lock`
    # `nix flake lock --override-input nixpkgs github:nixos/nixpkgs/<commit-hash>`
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia-flake = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    cwest-niri = {
      url = "github:Chris4942/cwest-niri";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      nvf,
      nixos-hardware,
      cwest-niri,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      cwest-niri-overlay = final: prev: {
        cwest-niri = cwest-niri.packages.${final.stdenv.hostPlatform.system}.cwest-niri;
      };
      pkgs = import nixpkgs {
        inherit system;
        overlays = [ cwest-niri-overlay ];
      };
    in
    {
      nixosConfigurations = {
        # Desktop with walnut inlay in the front
        walnut = import ./hardware/machines/walnut inputs;
        # Macbook pro
        virginia-greening = import ./hardware/machines/virginia-greening inputs;
        cwest-usb = import ./hardware/machines/cwest-usb inputs;
        cwest-usb-iso = import ./hardware/machines/cwest-usb-iso inputs;
        server = import ./hardware/machines/server inputs;
        silver = import ./hardware/machines/silver inputs;
      };

      nixosModules.cwest-niri = { ... }: {
        nixpkgs.overlays = [
          cwest-niri-overlay
        ];
      };

      homeConfigurations = {
        "deck" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          modules = [
            nvf.homeManagerModules.default
            ./users/deck
          ];
        };
      };

      formatter.x86_64-linux = pkgs.nixfmt-tree;
    };

  nixConfig = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
}
