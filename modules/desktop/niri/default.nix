{ lib, pkgs, ... }:

{
  imports = [
    ./gsr-ui.nix
    ./hyprlock.nix
    ./rofi.nix
    ./waybar.nix
  ];

  programs.niri.enable = true;
  environment.etc."niri/config.kdl".source = ./config.kdl;

  # Niri delegates the case power button to logind.
  services.logind.settings.Login.HandlePowerKey = "poweroff";
  environment.systemPackages = with pkgs; [
    alacritty
    awww
    bibata-cursors
    brightnessctl
    fuzzel
    playerctl
    waypaper
    wl-clipboard
    xwayland-satellite
  ];

  environment.pathsToLink = [ "/share/icons" ];
  services.greetd = {
    enable = true;
    settings.default_session = {
      user = "greeter";
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd 'niri-session'";
    };
  };

  systemd.services.greetd.wantedBy = lib.mkForce [ "multi-user.target" ];
}
