{ lib, ... }:

{
  imports = [
    ./hyprland
    ./theme.nix
    ./ly
    ./gpu-screen-recorder.nix
    ./apps.nix
    ./minecraft.nix
  ];

  options.meow.desktop.primaryOutput = lib.mkOption {
    type = lib.types.strMatching "[A-Za-z0-9]+(-[A-Za-z0-9]+)*";
    example = "DP-3";
    description = "Connector name of the primary display, used by display helpers and Xwayland.";
  };

  options.meow.desktop.secondaryOutput = lib.mkOption {
    type = lib.types.strMatching "[A-Za-z0-9]+(-[A-Za-z0-9]+)*";
    example = "HDMI-A-1";
    description = "Connector name of the secondary display.";
  };

  options.meow.desktop.font = lib.mkOption {
    type = lib.types.str;
    example = "Terminess Nerd Font Mono";
    description = "Font family used across the desktop.";
  };
}
