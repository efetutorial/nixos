{ config, ... }:

{
  networking.wg-quick.interfaces.wg0 = {
    configFile = config.age.secrets.wg0.path;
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
