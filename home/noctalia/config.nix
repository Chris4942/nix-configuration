{ noctalia-flake, config, ... }:
let
  cwest = config.cwest.noctalia;
in
{
  imports = [
    noctalia-flake.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    settings = {
      bar.default = {
        start = [
          # Left
          "launcher"
          "workspaces"
          "active_window"
        ];
      };
      wallpaper.default.path = cwest.background;
      dock = {
        enabled = true;
        reserve_space = false;
        auto_hide = false;
        smart_auto_hide = true;
        auto_hide_reveal_delay_ms = 100;
      };
    };
  };
}
