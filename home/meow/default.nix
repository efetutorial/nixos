{ ... }:

{
  imports = [
    ./fish.nix
    ./desktop.nix
    ./kitty.nix
    ./neovim.nix
    ./hyprland
    ./quickshell.nix
    ./zed.nix
  ];

  home.stateVersion = "26.05";

  xdg.enable = true;
  xdg.configFile."fastfetch/config.jsonc" = {
    source = ./fastfetch/config.jsonc;
    force = true;
  };
}
