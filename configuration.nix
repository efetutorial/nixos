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

  system.stateVersion = "26.05";
}
