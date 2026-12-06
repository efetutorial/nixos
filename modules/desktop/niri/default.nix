{
  config,
  pkgs,
  ...
}:

let
  inherit (config.meow.desktop) primaryOutput;
in {
  programs.niri.enable = true;
  programs.hyprlock.enable = true;
  security.soteria.enable = true;
  security.polkit.enablePkexecWrapper = true;

  # Niri delegates the case power button to logind.
  services.logind.settings.Login.HandlePowerKey = "poweroff";

  environment.systemPackages = with pkgs; [
    alacritty
    bibata-cursors
    brightnessctl
    cliphist
    durdraw
    imagemagick
    mako
    nwg-clipman
    playerctl
    rofi
    swaybg
    swayosd
    waybar
    waypaper
    wl-clipboard
    xwayland-satellite
  ];
  environment.pathsToLink = [ "/share/icons" ];
  services.dbus.packages = [ pkgs.mako ];

  environment.etc = {
    "niri/config.kdl".source = pkgs.replaceVars ./config.kdl { inherit primaryOutput; };

    "xdg/waybar/config.jsonc".source = ./waybar/config.jsonc;
    "xdg/waybar/style.css".source = ./waybar/style.css;
    "xdg/swayosd/style.css".source = ./swayosd.css;
    "xdg/rofi/config.rasi".source = ./rofi/config.rasi;
    "xdg/hypr/hyprlock.conf".source = ./hyprlock.conf;
    "xdg/gammastep/config.ini".source = ./gammastep.ini;
  };

  # Night light, toggled from the Waybar module.
  systemd.user.services.gammastep = {
    description = "Display colour temperature adjustment";
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.gammastep}/bin/gammastep -c /etc/xdg/gammastep/config.ini";
      Restart = "on-failure";
    };
  };

}
