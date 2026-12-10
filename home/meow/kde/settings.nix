{ ... }:

{
  programs.plasma.kwin.effects.blur.enable = true;
  programs.plasma.workspace.colorScheme = "MrbDark";

  xdg.dataFile."color-schemes/MrbDark.colors".source = ./MrbDark.colors;
  xdg.dataFile."aurorae/themes/MrbWin".source = ./aurorae/MrbWin;
  xdg.dataFile."plasma/desktoptheme/MrbBreeze".source = ./plasma/MrbBreeze;

  programs.plasma.workspace.theme = "MrbBreeze";

  programs.plasma.workspace.windowDecorations = {
    library = "org.kde.kwin.aurorae.v2";
    theme = "__aurorae__svg__MrbWin";
  };

  xdg.configFile."autostart/gpu-screen-recorder-ui.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=GPU Screen Recorder UI
    Exec=gsr-ui launch-hide
    Icon=gpu-screen-recorder
    NoDisplay=true
    OnlyShowIn=KDE;
    X-KDE-autostart-after=panel
    X-GNOME-Autostart-enabled=true
  '';

  programs.plasma.configFile = {
    "kdeglobals"."KFileDialog Settings" = {
      "Allow Expansion" = false;
      "Automatically select filename extension" = true;
      "Breadcrumb Navigation" = true;
      "Decoration position" = 2;
      "Show Full Path" = false;
      "Show Inline Previews" = true;
      "Show Preview" = false;
      "Show Speedbar" = true;
      "Show hidden files" = false;
      "Sort by" = "Name";
      "Sort directories first" = true;
      "Sort hidden files last" = false;
      "Sort reversed" = false;
      "Speedbar Width" = 157;
      "View Style" = "DetailTree";
    };

    dolphinrc = {
      General = {
        GlobalViewProps = true;
      };

      "KFileDialog Settings" = {
        "Places Icons Auto-resize" = false;
        "Places Icons Static Size" = 22;
      };

      MainWindow.MenuBar = "Disabled";
    };

    kwinrc."Effect-overview" = {
      BorderActivate = 9;
      GridBorderActivate = 9;
    };

    kwinrc."Effect-slide" = {
      HorizontalGap = 10;
      VerticalGap = 5;
    };

    klipperrc.General = {
      KeepClipboardContents = true;
      SaveImages = true;
    };
  };
}
