{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/boot.nix
    ./modules/system.nix
    ./modules/users.nix
    ./modules/audio.nix
    ./modules/hardware
    ./modules/networking
    ./modules/services
    ./modules/packages.nix
    ./modules/programs.nix
    ./modules/desktop
  ];

  meow.desktop.primaryOutput = "DP-3";
  meow.desktop.secondaryOutput = "HDMI-A-1";
  meow.hardware.iriunWebcam.enable = true;

  system.stateVersion = "26.05";
}
