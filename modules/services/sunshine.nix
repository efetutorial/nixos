{ pkgs, ... }:

{
  services.sunshine = {
    enable = true;
    package = pkgs.sunshine.override { cudaSupport = true; };
    autoStart = true;
    capSysAdmin = true;
    openFirewall = false;
  };

  networking.firewall.interfaces.wg0 = {
    allowedTCPPorts = [
      47984
      47989
      47990
      48010
    ];
    allowedUDPPorts = [
      47998
      47999
      48000
      48002
      48010
    ];
  };

  # Restrict LAN access to the local IPv4 subnet; eno1 also has public IPv6.
  networking.firewall.extraCommands = ''
    iptables -w -A nixos-fw -i eno1 -s 192.168.1.0/24 -p tcp -m multiport --dports 47984,47989,47990,48010 -j nixos-fw-accept
    iptables -w -A nixos-fw -i eno1 -s 192.168.1.0/24 -p udp -m multiport --dports 47998,47999,48000,48002,48010 -j nixos-fw-accept
  '';
}
