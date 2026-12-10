{ ... }:

{
  imports = [
    ./settings.nix
    ./shortcuts.nix
    ./desktop.nix
    ./behavior.nix
  ];

  programs.plasma = {
    enable = true;
    overrideConfig = false;
  };
}
