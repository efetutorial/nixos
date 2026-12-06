{ ... }:

{
  imports = [ ./settings.nix ];

  programs.plasma = {
    enable = true;

    overrideConfig = false;
  };
}
