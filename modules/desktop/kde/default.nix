{ ... }:

{
  services.xserver.enable = true;
  services.desktopManager.plasma6.enable = true;

  environment.etc."xdg/kdeglobals".source = ./kdeglobals;

  services.logind.settings.Login.HandlePowerKey = "poweroff";
}
