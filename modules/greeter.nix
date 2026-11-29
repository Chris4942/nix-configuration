{ pkgs, ... }:

let
  westonConfig = pkgs.writeText "weston.ini" ''
    [output]
    name=HDMI-A-1
    mode=off
  '';
in
{
  services.displayManager.sddm = {
    enable = true;

    wayland = {
      enable = true;
      compositor = "weston";
    };

    settings.Wayland.CompositorCommand = "${pkgs.weston}/bin/weston --shell=kiosk --config=${westonConfig}";
  };
}
