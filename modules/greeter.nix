{
  services.displayManager.regreet = {
    enable = true;
    settings = {
      background = {
        path = ../data/backgrounds/wallhaven-qr3175_2560x1440.png;
        fit = "fill";
      };
      GTK = {
        application_prefer_dark_theme = true;
        icon_theme_name = "Adwaita";
      };
    };
  };

  services.greetd = {
    enable = true;
  };
}
