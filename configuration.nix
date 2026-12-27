{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules/boot.nix
    ./modules/eac.nix
    ./modules/system.nix
    ./modules/users.nix
    ./modules/secrets.nix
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
  meow.desktop.font = "Terminess Nerd Font Mono";

  system.stateVersion = "26.05";
}
