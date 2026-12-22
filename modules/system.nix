{ config, pkgs, ... }:

{
  time.timeZone = "Europe/Istanbul";
  i18n.defaultLocale = "en_US.UTF-8";
  services.xserver.xkb.layout = "tr";
  console.keyMap = "trq";

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };

  programs.nix-ld.enable = true;

  boot.kernel.sysctl."fs.inotify.max_user_watches" = 2097152;

  powerManagement.cpuFreqGovernor = "performance";

  fonts.packages = with pkgs; [
    font-awesome
    nerd-fonts.symbols-only
    nerd-fonts.terminess-ttf
  ];

  fonts.fontconfig = {
    defaultFonts = {
      sansSerif = [ config.meow.desktop.font ];
      serif = [ config.meow.desktop.font ];
      monospace = [ config.meow.desktop.font ];
    };
  };
}
