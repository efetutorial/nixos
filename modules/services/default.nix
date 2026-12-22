{ ... }:

{
  imports = [ ./sunshine.nix ];

  virtualisation.vmware.host.enable = true;

  services.speechd.enable = false;
}
