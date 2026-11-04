{
  lib,
  pkgs,
  inputs,
  ...
}:

let
  # patchelf 0.19.2 corrupts vmnet-natd's ELF load segments; use the older one.
  oldPatchelf = inputs.nixpkgs-audacity.legacyPackages.${pkgs.stdenv.hostPlatform.system}.patchelf;
in
{
  imports = [ ./sunshine.nix ];

  virtualisation.vmware.host = {
    enable = true;
    package = pkgs.vmware-workstation.overrideAttrs (old: {
      nativeBuildInputs = [ oldPatchelf ] ++ (old.nativeBuildInputs or [ ]);
      preInstall = (old.preInstall or "") + ''
        export PATH="${oldPatchelf}/bin:$PATH"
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
