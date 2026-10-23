{ lib, pkgs, ... }:

let
  # GLFW on Wayland otherwise treats the first advertised output as primary.
  minecraftGlfw = (pkgs.glfw3.override { withMinecraftPatch = true; }).overrideAttrs (old: {
    pname = "glfw-minecraft-primary-dp";
    postPatch = (old.postPatch or "") + ''
      substituteInPlace src/wl_monitor.c \
        --replace-fail '_glfwInputMonitor(monitor, GLFW_CONNECTED, _GLFW_INSERT_LAST);' \
        '_glfwInputMonitor(monitor, GLFW_CONNECTED, strcmp(monitor->name, "DP-3") == 0 ? _GLFW_INSERT_FIRST : _GLFW_INSERT_LAST);'
    '';
  });

in
{
  imports = [
    ./gsr-ui.nix
    ./hyprlock.nix
    ./ly
    ./rofi.nix
    ./waybar.nix
    ./wallpaper.nix
  ];

  programs.niri.enable = true;
  security.soteria.enable = true;
  security.polkit.enablePkexecWrapper = true;
  environment.etc."niri/config.kdl".source = ./config.kdl;
  environment.etc."minecraft-wayland/libglfw.so".source = "${minecraftGlfw}/lib/libglfw.so";

  # Existing Prism profiles use this stable path, including the global default.
  system.activationScripts.minecraftWaylandGlfw = lib.stringAfter [ "users" ] ''
    ${pkgs.coreutils}/bin/install -d -o meow -g users /home/meow/.local/share/minecraft-wayland
    ${pkgs.coreutils}/bin/ln -sfn ${minecraftGlfw} /home/meow/.local/share/minecraft-wayland/glfw
    ${pkgs.coreutils}/bin/chown -h meow:users /home/meow/.local/share/minecraft-wayland/glfw
  '';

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

  # Niri delegates the case power button to logind.
  services.logind.settings.Login.HandlePowerKey = "poweroff";
  environment.systemPackages = with pkgs; [
    alacritty
    bibata-cursors
    brightnessctl
    durdraw
    fuzzel
    playerctl
    waypaper
    wl-clipboard
    xwayland-satellite
  ];

  environment.pathsToLink = [ "/share/icons" ];
}
