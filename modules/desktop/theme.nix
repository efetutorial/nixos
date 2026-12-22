{ pkgs, ... }:

{
  environment.pathsToLink = [
    "/share/color-schemes"
    "/share/kstyle"
  ];
  environment.systemPackages = [ pkgs.kdePackages.qtwayland ];

  environment.sessionVariables.GTK_THEME = "adw-gtk3-dark";
}
