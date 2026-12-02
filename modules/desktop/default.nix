{ lib, ... }:

{
  imports = [
    ./niri
    ./fish.nix
    ./apps.nix
    ./minecraft.nix
  ];

  options.meow.desktop.primaryOutput = lib.mkOption {
    type = lib.types.strMatching "[A-Za-z0-9]+(-[A-Za-z0-9]+)*";
    example = "DP-3";
    description = "Connector name of the primary display in Niri and Xwayland.";
  };
}
