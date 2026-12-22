{
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  fontName = osConfig.meow.desktop.font;
  fontSize = 13.5;

  gtkColors = {
    accent_color = "#3daee9";
    accent_bg_color = "#3daee9";
    accent_fg_color = "#0f0f0f";
    window_bg_color = "#0f0f0f";
    window_fg_color = "#fcfcfc";
    view_bg_color = "#0f0f0f";
    view_fg_color = "#fcfcfc";
    headerbar_bg_color = "#0f0f0f";
    headerbar_fg_color = "#fcfcfc";
    headerbar_backdrop_color = "#0f0f0f";
    headerbar_border_color = "#ffffff1a";
    headerbar_shade_color = "rgba(0, 0, 0, 0.36)";
    sidebar_bg_color = "#1d1f22";
    sidebar_fg_color = "#fcfcfc";
    sidebar_backdrop_color = "#1d1f22";
    card_bg_color = "#1d1f22";
    card_fg_color = "#fcfcfc";
    dialog_bg_color = "#1d1f22";
    dialog_fg_color = "#fcfcfc";
    popover_bg_color = "#1d1f22";
    popover_fg_color = "#fcfcfc";
    destructive_color = "#fcfcfc";
    destructive_bg_color = "#da4453";
    success_color = "#27ae60";
    warning_color = "#f67400";
    error_color = "#da4453";
  };

  defineColors = lib.concatLines (
    lib.mapAttrsToList (name: value: "@define-color ${name} ${value};") gtkColors
  );
  rootVariables = lib.concatLines (
    lib.mapAttrsToList (
      name: value: "  --${lib.replaceStrings [ "_" ] [ "-" ] name}: ${value};"
    ) gtkColors
  );

  schemeName = "MrbDark";

  baseColors = {
    BackgroundAlternate = "22,22,24";
    BackgroundNormal = "15,15,15";
    DecorationFocus = "100,146,216";
    DecorationHover = "100,146,216";
    ForegroundActive = "180,198,225";
    ForegroundInactive = "154,154,162";
    ForegroundLink = "166,229,235";
    ForegroundNegative = "226,170,174";
    ForegroundNeutral = "235,203,149";
    ForegroundNormal = "236,236,238";
    ForegroundPositive = "191,235,149";
    ForegroundVisited = "200,170,220";
  };

  colorScheme = {
    "ColorEffects:Disabled" = {
      Color = "56,56,58";
      ColorAmount = "0";
      ColorEffect = "0";
      ContrastAmount = "0.65";
      ContrastEffect = "1";
      IntensityAmount = "0.1";
      IntensityEffect = "2";
    };
    "ColorEffects:Inactive" = {
      ChangeSelectionColor = "true";
      Color = "112,111,110";
      ColorAmount = "0.025";
      ColorEffect = "2";
      ContrastAmount = "0.1";
      ContrastEffect = "2";
      Enable = "false";
      IntensityAmount = "0";
      IntensityEffect = "0";
    };
    "Colors:Button" = baseColors // {
      BackgroundAlternate = "45,62,90";
      BackgroundNormal = "28,28,30";
    };
    "Colors:Complementary" = baseColors;
    "Colors:Header" = baseColors;
    "Colors:Selection" = baseColors // {
      BackgroundAlternate = "45,62,90";
      BackgroundNormal = "100,146,216";
      ForegroundActive = "255,255,255";
      ForegroundInactive = "210,220,235";
      ForegroundLink = "225,245,248";
      ForegroundNegative = "255,205,208";
      ForegroundNeutral = "255,230,185";
      ForegroundNormal = "255,255,255";
      ForegroundPositive = "220,250,195";
      ForegroundVisited = "235,215,245";
    };
    "Colors:Tooltip" = baseColors // {
      BackgroundNormal = "28,28,30";
    };
    "Colors:View" = baseColors;
    "Colors:Window" = baseColors;
  };

  kdeFont = "${fontName},${builtins.toJSON fontSize},-1,5,400,0,0,0,0,0,0,0,0,0,0,1";
in
{
  fonts.fontconfig.enable = false;

  gtk = {
    enable = true;
    colorScheme = "dark";
    font = {
      name = fontName;
      size = fontSize;
    };
    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    gtk3.extraCss = defineColors;
    gtk4.extraCss = ''
      ${defineColors}
      :root {
      ${rootVariables}}
    '';
  };

  qt = {
    enable = true;
    platformTheme.name = "kde";
    kde.settings.kdeglobals = lib.recursiveUpdate colorScheme {
      "Colors:Header".Inactive = baseColors;
      General = {
        ColorScheme = schemeName;
        font = kdeFont;
        fixed = kdeFont;
        menuFont = kdeFont;
        toolBarFont = kdeFont;
        smallestReadableFont = kdeFont;
      };
      Icons.Theme = "Papirus-Dark";
    };
  };

  xdg.dataFile."color-schemes/${schemeName}.colors".text = lib.generators.toINI { } (
    colorScheme
    // {
      "Colors:Header][Inactive" = baseColors;
      General = {
        ColorScheme = schemeName;
        Name = schemeName;
      };
    }
  );
}
