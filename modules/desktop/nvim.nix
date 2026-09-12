{ ... }:

{
  # User configuration is kept versioned with the NixOS configuration.
  # Neovim discovers this as its XDG fallback when ~/.config/nvim is absent.
  environment.etc."xdg/nvim".source = ./nvim;
}
