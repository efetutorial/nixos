{ pkgs, ... }:

{
  environment.etc."niri/scripts/set-wallpaper".source = pkgs.writeShellScript "set-wallpaper" ''
    exec ${pkgs.swaybg}/bin/swaybg -i ${./wallpapers/wallhaven-xek51o.png} -m fill
  '';
}
