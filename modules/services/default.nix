{ pkgs, inputs, ... }:

let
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

  services.speechd.enable = false;
}
