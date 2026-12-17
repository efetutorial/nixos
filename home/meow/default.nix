{ ... }:

{
  imports = [
    ./desktop.nix
    ./fastfetch.nix
    ./fish.nix
    ./kitty.nix
    ./neovim.nix
    ./hyprland
    ./quickshell.nix
    ./zed.nix
  ];

  home.username = "meow";
  home.homeDirectory = "/home/meow";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
  xdg.enable = true;
}
