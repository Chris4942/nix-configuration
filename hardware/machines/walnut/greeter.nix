{ pkgs, config, ... }:
let
  swayConfig = pkgs.writeText "greetd-sway-config" ''
    include /etc/sway/config.d/*

    output HDMI-A-1 disable
    exec "${config.services.displayManager.regreet.package}/bin/regreet; ${pkgs.sway}/bin/swaymsg exit"
  '';
in
{
  services.displayManager.regreet = {
    enable = true;
    settings = {
      background.path = ../../../data/backgrounds/wallhaven-qr3175_2560x1440.png;
      GTK = {
        application_prefer_dark_theme = true;
        icon_theme_name = "Adwaita";
      };
    };
  };

  services.greetd = {
    enable = true;
    settings = {
      default_session.command = "${pkgs.sway}/bin/sway --config ${swayConfig}";
    };
  };
}
