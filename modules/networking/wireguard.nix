{ ... }:

{
  networking.wg-quick.interfaces.wg0 = {
    configFile = "/etc/nixos/modules/networking/wg0.conf";
    autostart = true;
  };

  # Retry if the network or the peer's DNS name is unavailable during boot.
  systemd.services.wg-quick-wg0 = {
    startLimitIntervalSec = 0;
    serviceConfig = {
      Restart = "on-failure";
      RestartSec = "5s";
    };
  };
}
