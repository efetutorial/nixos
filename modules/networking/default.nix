{ ... }:

{
  imports = [ ./wireguard.nix ];

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
    nameservers = [
      "192.168.1.9"
      "1.1.1.1"
    ];

    # KDE Connect
    firewall.allowedTCPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
    firewall.allowedUDPPortRanges = [
      {
        from = 1714;
        to = 1764;
      }
    ];
  };
}
