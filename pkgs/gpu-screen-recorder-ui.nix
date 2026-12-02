{
  lib,
  stdenv,
  fetchzip,
  gpu-screen-recorder,
  gpu-screen-recorder-notification,
  gsettings-desktop-schemas,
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
  libva,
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
  version = "2.0.1";

  src = fetchzip {
    url = "https://dec05eba.com/snapshot/gpu-screen-recorder-ui.git.r846.a37ddc3.tar.gz";
    hash = "sha256-OTWMMeCdc6GvpdRdj6TDyggL+zCMa24I3e4O0wNtfwA=";
    stripRoot = false;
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
    gpu-screen-recorder.ffmpeg
    libcap
    libdrm
    libglvnd
    libpulseaudio
    libva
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
      --prefix PATH : "/run/wrappers/bin:${
        lib.makeBinPath [
          gpu-screen-recorder
          gpu-screen-recorder-notification
        ]
      }" \
      --prefix XDG_DATA_DIRS : "${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}:/run/opengl-driver/lib"
  '';

  meta = {
    description = "ShadowPlay-style overlay UI for GPU Screen Recorder";
    homepage = "https://git.dec05eba.com/gpu-screen-recorder-ui";
    license = lib.licenses.gpl3Only;
    mainProgram = "gsr-ui";
    platforms = lib.platforms.linux;
  };
})
