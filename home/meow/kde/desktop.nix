{ config, ... }:

{
  home.file.".local/share/wallpapers/autumn.jpg".source = ./wallpapers/autumn.jpg;
  programs.plasma.workspace.wallpaper = "${config.home.homeDirectory}/.local/share/wallpapers/autumn.jpg";

  programs.plasma.panels = [
    {
      location = "bottom";
      height = 44;
      floating = false;
      opacity = "opaque";
      widgets = [
        {
          kickoff = {
            icon = "nix-snowflake";
            settings.General = {
              favoritesPortedToKAstats = true;
              systemFavorites = "suspend\\,hibernate\\,reboot\\,shutdown";
            };
          };
        }
        {
          iconTasks.launchers = [ "applications:helium.desktop" ];
        }
        "org.kde.plasma.marginsseparator"
        "org.kde.plasma.pager"
        {
          systemTray.items.extra = [
            "org.kde.kdeconnect"
            "org.kde.plasma.clipboard"
            "org.kde.plasma.mediacontroller"
            "org.kde.plasma.manage-inputmethod"
            "org.kde.plasma.cameraindicator"
            "org.kde.plasma.devicenotifier"
            "org.kde.plasma.notifications"
            "org.kde.plasma.weather"
            "org.kde.plasma.networkmanagement"
            "org.kde.plasma.keyboardindicator"
            "org.kde.plasma.dwellclicker"
            "org.kde.kscreen"
            "org.kde.plasma.brightness"
            "org.kde.plasma.battery"
            "org.kde.plasma.keyboardlayout"
            "org.kde.plasma.volume"
            "org.kde.merkuro.contact.applet"
          ];
        }
        {
          name = "org.kde.plasma.digitalclock";
          config.Appearance = {
            customDateFormat = "dd.MM.yyyy";
            dateFormat = "custom";
            fontWeight = 400;
            use24hFormat = 2;
          };
        }
        "org.kde.plasma.showdesktop"
      ];
    }
  ];
}
