{
  nixpkgs,
  home-manager,
  nvf,
  noctalia-flake,
  cwest-niri,
  self,
  ...
}:
nixpkgs.lib.nixosSystem {
  specialArgs = {
    inherit
      home-manager
      nvf
      noctalia-flake
      cwest-niri
      ;
  };
  modules = [
    # self.nixosModules.cwest-niri
    ./configuration.nix
    # ../../../modules/fonts.nix
    # ../../../modules/localization/new-york.nix
    # ../../../modules/bash/nixos-module.nix
    # ../../../modules/syncthing.nix
    # ../../../modules/nix-ld.nix
    # ../../../modules/xinput.nix
    # ../../../modules/steam.nix
    # ../../../modules/audio.nix
    # ../../../modules/nvf/module.nix
    ./hardware.nix
    # ./wake-on-lan.nix
    # ../../../hardware/drivers/amdgpu.nix
    # # ../../../modules/desktop-environment/gnome.nix
    # ../../../modules/libre-office.nix
    # ../../../modules/automated-garbage-collection.nix
    # # ../../../modules/desktop-environment/hyprland.nix
    # ../../../modules/enable-bluetooth-on-boot.nix
    # # ../../../modules/fcitx5.nix
    # ../../../modules/anki.nix
    # nvf.nixosModules.default
    # home-manager.nixosModules.default
    # ../../../modules/xdg.nix
    # # ./vm.nix
    # ../../../modules/desktop-environment/niri.nix
    # ../../../modules/greeter.nix
    # ../../../modules/desktop-environment/kde.nix
  ];# 
}
