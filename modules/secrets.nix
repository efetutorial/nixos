{ inputs, pkgs, ... }:

{
  age.identityPaths = [ "/var/lib/agenix/key.txt" ];

  age.secrets.wg0.file = ../secrets/wg0.age;

  environment.systemPackages = [
    inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
