{ ... }:

{
  imports = [ ./settings.nix ];

  programs.plasma = {
    enable = true;

    # Let Plasma remain interactive while Nix manages settings we declare.
    # Set this to true only after reviewing and capturing all desired settings.
    overrideConfig = false;
  };
}
