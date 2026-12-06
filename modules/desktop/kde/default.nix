{ ... }:

{
  services.xserver.enable = true;
  services.desktopManager.plasma6.enable = true;

  # System-wide default palette; user choices are captured by Plasma Manager.
  environment.etc."xdg/kdeglobals".source = ./kdeglobals;

  # Keep the physical power button's action explicit across desktop sessions.
  services.logind.settings.Login.HandlePowerKey = "poweroff";
}
