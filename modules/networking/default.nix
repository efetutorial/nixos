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
  };
}
