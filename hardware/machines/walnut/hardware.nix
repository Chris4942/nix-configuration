{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:
{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "ahci"
    "usb_storage"
    "usbhid"
    "sd_mod"
  ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  systemd.tmpfiles.rules = [ "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}" ];

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/edc73ff8-81a5-4417-93d3-bd99b7a6bd1f";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/F54B-1902";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  # For more on these options see
  # https://nixos.org/manual/nixos/unstable/#ch-file-systems
  fileSystems."/mnt/games-raw" = {
    device = "/dev/disk/by-label/GAMES";
    fsType = "ext4";
    options = [
      "nofail"
      "x-systemd.automount"
    ];
  };

  environment.systemPackages = [ pkgs.bindfs ];

  fileSystems."/mnt/games" = {
    device = "/mnt/games-raw";
    fsType = "fuse.bindfs";
    options = [
      "nofail"
      "perms=0660:+X"
      "mirror-only=@gamers"
      "create-for-group=gamers"
      "create-with-perms=0660:+X"
    ];
  };

  swapDevices = [
    { device = "/dev/disk/by-uuid/c653a2bb-eb7b-4488-9553-846bbc22bdd1"; }
  ];

  # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
  # (the default) this is the recommended approach. When using systemd-networkd it's
  # still possible to use this option, but it's recommended to use it in conjunction
  # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
  networking.useDHCP = lib.mkDefault true;
  # networking.interfaces.enp11s0.useDHCP = lib.mkDefault true;
  # networking.interfaces.wlp12s0.useDHCP = lib.mkDefault true;

  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  hardware.graphics.extraPackages = with pkgs; [
    rocmPackages.clr.icd
  ];
  hardware.graphics.enable32Bit = true;
}
