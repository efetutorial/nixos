{ config, lib, ... }:

{
  eac.enable = true;

  boot.lanzaboote = {
    autoGenerateKeys.enable = true;
    autoEnrollKeys.enable = true;
  };

  hardware.openrazer.enable = lib.mkIf config.eac.isEacSystem (lib.mkForce false);
  virtualisation.vmware.host.enable = lib.mkIf config.eac.isEacSystem (lib.mkForce false);
  powerManagement.cpuFreqGovernor = lib.mkIf config.eac.isEacSystem (lib.mkForce null);
  boot.kernelParams = lib.mkIf config.eac.isEacSystem [ "cpufreq.default_governor=performance" ];
}
