{
  inputs,
  pkgs,
  ...
}:

let
  gsrUi = pkgs.callPackage ../../../pkgs/gpu-screen-recorder-ui.nix { };

  setWallpaper = pkgs.writeShellScript "set-wallpaper" ''
    exec ${pkgs.swaybg}/bin/swaybg -i ${./wallpapers/wallhaven-xek51o.png} -m fill
  '';

  script = name: {
    source = ./scripts/${name};
    mode = "0755";
  };
in
{
  imports = [ ./ly ];

  programs.niri.enable = true;
  programs.hyprlock.enable = true;
  security.soteria.enable = true;
  security.polkit.enablePkexecWrapper = true;

  # Niri delegates the case power button to logind.
  services.logind.settings.Login.HandlePowerKey = "poweroff";

  environment.systemPackages = with pkgs; [
    alacritty
    bibata-cursors
    bluez
    brightnessctl
    cliphist
    durdraw
    fuzzel
    playerctl
    rofi
    waybar
    waypaper
    wl-clipboard
    xwayland-satellite
    gsrUi
  ];
  environment.pathsToLink = [ "/share/icons" ];

  environment.etc = {
    "niri/config.kdl".source = ./config.kdl;
    "niri/scripts/set-wallpaper".source = setWallpaper;
    "niri/scripts/bluetooth-menu" = script "bluetooth-menu";
    "niri/scripts/bluetooth-status" = script "bluetooth-status";
    "niri/scripts/cliphist-menu" = script "cliphist-menu";
    "niri/scripts/nightlight" = script "nightlight";

    "xdg/waybar/config.jsonc".source = ./waybar/config.jsonc;
    "xdg/waybar/style.css".source = ./waybar/style.css;
    "xdg/rofi/config.rasi".source = ./rofi/config.rasi;
    "xdg/rofi/clipboard.rasi".source = ./rofi/clipboard.rasi;
    "xdg/rofi/bluetooth.rasi".source = ./rofi/bluetooth.rasi;
    "xdg/hypr/hyprlock.conf".source = ./hyprlock.conf;
    "xdg/gammastep/config.ini".source = ./gammastep.ini;
  };

  # Night light, toggled from the Waybar module.
  systemd.user.services.gammastep = {
    description = "Display colour temperature adjustment";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.gammastep}/bin/gammastep -c /etc/xdg/gammastep/config.ini";
      Restart = "on-failure";
    };
  };

  # Prefer the Philips display in X11 applications as well as in Niri.
  systemd.user.services.niri-primary-output = {
    description = "Set the Philips display as the primary Xwayland output";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    unitConfig.ConditionEnvironment = "XDG_CURRENT_DESKTOP=niri";
    serviceConfig.Type = "oneshot";
    script = ''
      for attempt in $(seq 1 30); do
        if ${pkgs.xrandr}/bin/xrandr --query 2>/dev/null | ${pkgs.gnugrep}/bin/grep -q '^DP-3 connected'; then
          exec ${pkgs.xrandr}/bin/xrandr --output DP-3 --primary
        fi
        sleep 1
      done
      echo "Philips DP-3 is unavailable; keeping the default primary output."
    '';
  };

  # GPU Screen Recorder with its overlay (Alt+Z).
  programs.gpu-screen-recorder = {
    enable = true;
    package =
      (import inputs.nixpkgs-gsr {
        system = pkgs.stdenv.hostPlatform.system;
      }).gpu-screen-recorder;
  };
  # The hotkey helper needs only this capability to create its virtual keyboard
  # on Wayland. Keep the privilege isolated from the overlay itself.
  security.wrappers.gsr-global-hotkeys = {
    source = "${gsrUi}/bin/gsr-global-hotkeys";
    owner = "root";
    group = "root";
    capabilities = "cap_setuid+ep";
  };
}
