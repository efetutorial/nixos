{ pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_latest;

  imports = [
    ./hardware-configuration.nix
    ./local-machine.nix
    ./modules/system.nix
    ./modules/audio.nix
    ./modules/fonts.nix
    ./modules/hardware
    ./modules/networking
    ./modules/services
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/programs.nix
    ./modules/desktop/fish.nix
    ./modules/desktop/kitty.nix
    ./modules/desktop/niri
    ./modules/desktop/apps.nix
    ./modules/desktop/nvim.nix
  ];

  system.stateVersion = "26.05";
}
