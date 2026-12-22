{ ... }:

{
  imports = [
    ./fish.nix
    ./cli.nix
    ./fastfetch.nix
    ./kitty.nix
    ./neovim.nix
    ./hyprland
    ./quickshell.nix
    ./theme.nix
    ./zed.nix
  ];

  home.stateVersion = "26.05";

  xdg.enable = true;
}
