{
  lib,
  stdenv,
  fetchgit,
  meson,
  ninja,
  pkg-config,
  desktop-file-utils,
  wayland-scanner,
  makeWrapper,
  dbus,
  glib,
  libcap,
  libdrm,
  libglvnd,
  libpulseaudio,
  libxkbcommon,
  pango,
  wayland,
  libx11,
  libxcomposite,
  libxcursor,
  libxext,
  libxfixes,
  libxi,
  libxrandr,
  libxrender,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "gpu-screen-recorder-ui";
  version = "1.13.5";

  src = fetchgit {
    url = "https://repo.dec05eba.com/gpu-screen-recorder-ui";
    rev = "edfc70d99ba9adbce3f7e61642ac21ea1542e50f";
    hash = "sha256-ObIN8qD+34nXZv6v6vLK3f6bezVSXqOd0xPGci52awU=";
    fetchSubmodules = true;
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    desktop-file-utils
    wayland-scanner
    makeWrapper
  ];

  buildInputs = [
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
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}:/run/opengl-driver/lib"
  '';

  meta = {
    description = "ShadowPlay-style overlay UI for GPU Screen Recorder";
    homepage = "https://git.dec05eba.com/gpu-screen-recorder-ui";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
})
