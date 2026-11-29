{ pkgs, config, ... }:
let
  swayConfig = pkgs.writeText "greetd-sway-config" ''
    include /etc/sway/config.d/*

    output HDMI-A-1 disable
    exec "${config.programs.regreet.package}/bin/regreet; ${pkgs.sway}/bin/swaymsg exit"
  '';
in
{
  services.displayManager.regreet = {
    enable = true;
    settings = {
      # path = ../../data/backgrounds/wallhaven-0prwqe_2560x1440.png;
    };
  };

  services.greetd = {
    enable = true;
    settings = {
      default_session.command = "${pkgs.sway}/bin/sway --config ${swayConfig}";
    };
  };
}
