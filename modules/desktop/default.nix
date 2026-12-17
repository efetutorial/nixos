{ lib, ... }:

{
  imports = [
    ./hyprland
    ./qt
    ./ly
    ./gpu-screen-recorder.nix
    ./fish.nix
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
}
