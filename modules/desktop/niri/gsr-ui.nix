{ inputs, pkgs, ... }:

let
  gsrUi = pkgs.stdenv.mkDerivation (finalAttrs: {
    pname = "gpu-screen-recorder-ui";
    version = "1.13.5";

    src = pkgs.fetchgit {
      url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
      rev = "edfc70d99ba9adbce3f7e61642ac21ea1542e50f";
      hash = "sha256-ObIN8qD+34nXZv6v6vLK3f6bezVSXqOd0xPGci52awU=";
      fetchSubmodules = true;
    };

    nativeBuildInputs = with pkgs; [
      meson
      ninja
      pkg-config
      desktop-file-utils
      wayland-scanner
      makeWrapper
    ];

    buildInputs = with pkgs; [
      dbus
      glib
      libcap
      libdrm
      libglvnd
      libpulseaudio
      libxkbcommon
      pango
      wayland
      libx11
      libxcomposite
      libxcursor
      libxext
      libxfixes
      libxi
      libxrandr
      libxrender
    ];

    mesonFlags = [
      "-Dcapabilities=false"
      "-Ddesktop-files=true"
    ];

    postFixup = ''
      # Prefer the narrowly-capable NixOS wrapper for Wayland global hotkeys.
      # MGL loads libGL at runtime, so it needs an explicit Nix library path.
      wrapProgram $out/bin/gsr-ui \
        --prefix PATH : /run/wrappers/bin \
        --prefix LD_LIBRARY_PATH : "${pkgs.lib.makeLibraryPath [ pkgs.libglvnd ]}:/run/opengl-driver/lib"
    '';

    meta = {
      description = "ShadowPlay-style overlay UI for GPU Screen Recorder";
      homepage = "https://git.dec05eba.com/gpu-screen-recorder-ui";
      license = pkgs.lib.licenses.gpl3Only;
      platforms = pkgs.lib.platforms.linux;
    };
  });
in
{
  programs.gpu-screen-recorder = {
    enable = true;
    package =
      (import inputs.nixpkgs-gsr {
        system = pkgs.stdenv.hostPlatform.system;
      }).gpu-screen-recorder;
  };

  environment.systemPackages = [ gsrUi ];

  # The upstream hotkey helper needs only this capability to create its virtual
  # keyboard on Wayland. Keep the privilege isolated from the overlay itself.
  security.wrappers.gsr-global-hotkeys = {
    source = "${gsrUi}/bin/gsr-global-hotkeys";
    owner = "root";
    group = "root";
    capabilities = "cap_setuid+ep";
  };
}
