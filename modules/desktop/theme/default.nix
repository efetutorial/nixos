{ pkgs, ... }:

{
  environment.etc."xdg/kdeglobals".source = ./kdeglobals;
  environment.pathsToLink = [
    "/share/color-schemes"
    "/share/kstyle"
  ];
  environment.systemPackages = with pkgs; [
    kdePackages.qtwayland
    adw-gtk3
    papirus-icon-theme
  ];

  environment.sessionVariables = {
    QT_QPA_PLATFORMTHEME = "kde";
    GTK_THEME = "adw-gtk3-dark";
  };

  xdg.icons.enable = true;

  environment.etc."xdg/gtk-3.0/settings.ini".text = ''
    [Settings]
    gtk-theme-name=adw-gtk3-dark
    gtk-icon-theme-name=Papirus-Dark
    gtk-application-prefer-dark-theme=1
    gtk-font-name=Terminess Nerd Font Mono 13.5
  '';
  environment.etc."xdg/gtk-4.0/settings.ini".text = ''
    [Settings]
    gtk-theme-name=adw-gtk3-dark
    gtk-icon-theme-name=Papirus-Dark
    gtk-application-prefer-dark-theme=1
    gtk-font-name=Terminess Nerd Font Mono 13.5
  '';
}
