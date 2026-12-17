{ pkgs, ... }:

{
  environment.etc."xdg/kdeglobals".source = ./kdeglobals;

  environment.systemPackages = [ pkgs.kdePackages.qtwayland ];
}
