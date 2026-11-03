{ ... }:

{
  networking.wg-quick.interfaces.wg0 = {
    configFile = "/etc/nixos/modules/networking/wg0.conf";
    autostart = true;
  };

  systemd.services.wg-quick-wg0 = {
    startLimitIntervalSec = 0;
    serviceConfig = {
      Restart = "on-failure";
      RestartSec = "5s";
    };
  };
}
