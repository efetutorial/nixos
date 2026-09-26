{ lib, ... }:

{
  imports = [ ./sunshine.nix ];

  virtualisation.vmware.host.enable = true;

  systemd.user.services.speech-dispatcher = {
    enable = false;
    wantedBy = lib.mkForce [ ];
  };
  systemd.user.sockets.speech-dispatcher = {
    enable = false;
    wantedBy = lib.mkForce [ ];
  };
}
