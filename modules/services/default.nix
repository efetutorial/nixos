{
  lib,
  pkgs,
  inputs,
  ...
}:

{
  imports = [ ./sunshine.nix ];

  virtualisation.vmware.host = {
    enable = true;
    package = pkgs.vmware-workstation.overrideAttrs (old: {
      nativeBuildInputs = [
        inputs.nixpkgs-audacity.legacyPackages.${pkgs.stdenv.hostPlatform.system}.patchelf
      ]
      ++ (old.nativeBuildInputs or [ ]);
      preInstall = (old.preInstall or "") + ''
        export PATH="${
          inputs.nixpkgs-audacity.legacyPackages.${pkgs.stdenv.hostPlatform.system}.patchelf
        }/bin:$PATH"
      '';
    });
  };

  systemd.user.services.speech-dispatcher = {
    enable = false;
    wantedBy = lib.mkForce [ ];
  };
  systemd.user.sockets.speech-dispatcher = {
    enable = false;
    wantedBy = lib.mkForce [ ];
  };
}
