{ pkgs, ... }: {
  programs.wlr-which-key = {
    enable = true;
    settings = {
      font = "JetBrainsMono Nerd Font 12";
      background = "#282828d0";
      color = "#fbf1c7";
      border = "#8ec07c";
      separator = " ➜ ";
      border_width = 2;
      corner_r = 10;
      padding = 15;
      rows_per_column = 5;
      column_padding = 25;
      anchor = "center";
      margin_right = 0;
      margin_bottom = 0;
      margin_left = 0;
      margin_top = 0;
      menu = with pkgs; [
        {
          key = "b";
          desc = "Browser";
          cmd = "${firefox}/bin/firefox";
        }
        {
          key = "d";
          desc = "Discord";
          cmd = "${discord}/bin/discord";
        }
        {
          key = "p";
          desc = "Audio Controller";
          cmd = "${pavucontrol}/bin/pavucontrol";
        }
        {
          key = "l";
          desc = "Bluetooth Manager";
          cmd = "${blueman}/bin/blueman-manager";
        }
        {
          key = "t";
          desc = "Steam";
          cmd = "${steam}/bin/steam";
        }
        {
          key = "o";
          desc = "Obsidian";
          cmd = "${obsidian}/bin/obsidian";
        }
        {
          key = "s";
          desc = "Spotify";
          cmd = "${spotify}/bin/spotify";
        }
      ];
    };
  };
}
