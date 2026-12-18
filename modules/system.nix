{ pkgs, ... }:

{
  time.timeZone = "Europe/Istanbul";
  i18n.defaultLocale = "en_US.UTF-8";
  services.xserver.xkb.layout = "tr";
  console.keyMap = "trq";

  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [
    (final: prev: {
      code = prev.code.overrideAttrs (old: {
        buildInputs = (old.buildInputs or [ ]) ++ [ final.oniguruma ];
      });
    })
  ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
    persistent = true;
  };
  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };

  programs.nix-ld.enable = true;

  powerManagement.cpuFreqGovernor = "performance";

  fonts.packages = with pkgs; [
    font-awesome
    nerd-fonts.symbols-only
    nerd-fonts.terminess-ttf
  ];

  fonts.fontconfig = {
    antialias = true;
    hinting.enable = true;
    hinting.style = "slight";
    subpixel.rgba = "none";
    defaultFonts = {
      sansSerif = [ "Terminess Nerd Font Mono" ];
      serif = [ "Terminess Nerd Font Mono" ];
      monospace = [ "Terminess Nerd Font Mono" ];
    };
  };
}
