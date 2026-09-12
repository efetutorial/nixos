{ pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_latest;

  imports = [
    ./hardware-configuration.nix
    ./local-machine.nix
    ./modules/system.nix
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/iriun-webcam.nix
    ./modules/programs.nix
    ./modules/desktop/fish.nix
    ./modules/desktop/kitty.nix
    ./modules/desktop/rofi.nix
    ./modules/desktop/sway.nix
    ./modules/desktop/gsr-ui.nix
    ./modules/desktop/waybar.nix
    ./modules/desktop/hyprlock.nix
    ./modules/desktop/apps.nix
    ./modules/desktop/nvim.nix
  ];

  system.stateVersion = "26.05";
}
