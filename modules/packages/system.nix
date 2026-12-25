{ pkgs, ... }: {

  environment.systemPackages = import ../../packages/lists/cwest-system-standard.nix pkgs;
}
