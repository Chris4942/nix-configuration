# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  pkgs,
  home-manager,
  noctalia-flake,
  lib,
  ...
}:

{
  imports = [ ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "silver";

  networking.networkmanager.enable = true;

  services.tailscale.enable = true;
  services.xserver.enable = true;

  services.displayManager.defaultSession = lib.mkForce "niri";

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  home-manager = {
    extraSpecialArgs = {
      inherit home-manager noctalia-flake pkgs;
    };
    users = {
      cwest = import ./users/cwest.nix;
    };
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."cwest" = {
    isNormalUser = true;
    description = "Chris West";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    packages =
      (import ../../../packages/lists/cwest-user-standard.nix pkgs)
      ++ (with pkgs; [
        handbrake
        brightnessctl
        blender
        wl-clipboard
        seafile-client
        whatsapp-electron
      ]);
  };

  programs.firefox.enable = true;

  nixpkgs.config.allowUnfree = true;

  # Stops the /boot partition from filling up
  boot.loader.systemd-boot.configurationLimit = 20;

  system.stateVersion = "26.11"; # Do not change this

}
