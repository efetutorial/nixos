{
  config,
  pkgs,
  ...
}:

let
  inherit (config.meow.desktop) primaryOutput;

  gsrUi = pkgs.callPackage ../../../pkgs/gpu-screen-recorder-ui.nix {
    gpu-screen-recorder = config.programs.gpu-screen-recorder.package;
  };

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
    imagemagick
    mako
    playerctl
    rofi
    swaybg
    swayosd
    waybar
    waypaper
    wl-clipboard
    xwayland-satellite
    gsrUi
  ];
  environment.pathsToLink = [ "/share/icons" ];
  services.dbus.packages = [ pkgs.mako ];

  environment.etc = {
    "niri/config.kdl".source = pkgs.replaceVars ./config.kdl { inherit primaryOutput; };
    "niri/scripts/bluetooth-menu" = script "bluetooth-menu";
    "niri/scripts/bluetooth-status" = script "bluetooth-status";
    "niri/scripts/cliphist-menu" = script "cliphist-menu";
    "niri/scripts/nightlight" = script "nightlight";

    "xdg/waybar/config.jsonc".source = ./waybar/config.jsonc;
    "xdg/waybar/style.css".source = ./waybar/style.css;
    "xdg/swayosd/style.css".source = ./swayosd.css;
    "xdg/rofi/config.rasi".source = ./rofi/config.rasi;
    "xdg/rofi/clipboard.rasi".source = ./rofi/clipboard.rasi;
    "xdg/rofi/bluetooth.rasi".source = ./rofi/bluetooth.rasi;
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

  # Use the Niri primary display in X11 applications as well.
  systemd.user.services.niri-primary-output = {
    description = "Set ${primaryOutput} as the primary Xwayland output";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    unitConfig.ConditionEnvironment = "XDG_CURRENT_DESKTOP=niri";
    serviceConfig.Type = "oneshot";
    script = ''
      for attempt in $(seq 1 30); do
        if ${pkgs.xrandr}/bin/xrandr --query 2>/dev/null | ${pkgs.gnugrep}/bin/grep -q '^${primaryOutput} connected'; then
          exec ${pkgs.xrandr}/bin/xrandr --output ${primaryOutput} --primary
        fi
        sleep 1
      done
      echo "${primaryOutput} is unavailable; keeping the default primary output."
    '';
  };

  programs.gpu-screen-recorder = {
    enable = true;
    package = pkgs.gpu-screen-recorder.overrideAttrs (previous: {
      version = "6.2.1";
      src = pkgs.fetchzip {
        url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.r1564.663efa8.tar.gz";
        hash = "sha256-W3xBAztDEoOG09oyb8ikDVOdCznVDdVfYhykyi5ayNw=";
        stripRoot = false;
      };
      # Both releases use the same FFmpeg and NVENC headers and patch.
      passthru = previous.passthru // {
        inherit (pkgs.gpu-screen-recorder) ffmpeg;
      };
    });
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
