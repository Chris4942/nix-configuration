{ pkgs, config, ... }:
let
  swayConfig = pkgs.writeText "greetd-sway-config" ''
    include /etc/sway/config.d/*

    output HDMI-A-1 disable

    exec "${config.programs.regreet.package}/bin/regreet; ${pkgs.sway}/bin/swaymsg exit"
  '';
in
{
  programs.regreet.enable = true;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.sway}/bin/sway --config ${swayConfig}";
      };
    };
  };
}
