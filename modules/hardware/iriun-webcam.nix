# Iriun's upstream client is distributed as a Debian package.
{
  config,
  lib,
  pkgs,
  ...
}:

let
  # Backport https://github.com/NixOS/nixpkgs/pull/575861 until the pin includes it.
  # The combined kernel module tree generates its own depmod indexes.
  v4l2loopback = config.boot.kernelPackages.v4l2loopback.overrideAttrs (old: {
    installFlags = (old.installFlags or [ ]) ++ [ "DEPMOD=true" ];
  });

  iriunWebcam = pkgs.stdenv.mkDerivation rec {
    pname = "iriunwebcam";
    version = "2.9.3";

    src = pkgs.fetchurl {
      url = "https://iriun.com/iriunwebcam-${version}.deb";
      hash = "sha256-NjU2PsZCeIrKHlo/1F7peKtvaawKDSq11orhG8SoDMk=";
    };

    nativeBuildInputs = with pkgs; [
      dpkg
      autoPatchelfHook
      qt6.wrapQtAppsHook
    ];

    buildInputs = with pkgs; [
      alsa-lib
      avahi
      libdrm
      qt6.qtbase
      qt6.qtwayland
      stdenv.cc.cc.lib
    ];

    unpackPhase = ''
      runHook preUnpack
      dpkg-deb -x "$src" source
      cd source
      runHook postUnpack
    '';

    installPhase = ''
      runHook preInstall

      install -Dm755 usr/local/bin/iriunwebcam "$out/bin/iriunwebcam"
      install -Dm644 usr/share/pixmaps/iriunwebcam.png \
        "$out/share/pixmaps/iriunwebcam.png"
      install -Dm644 usr/share/applications/iriunwebcam.desktop \
        "$out/share/applications/iriunwebcam.desktop"
      substituteInPlace "$out/share/applications/iriunwebcam.desktop" \
        --replace-fail "Exec=/usr/local/bin/iriunwebcam" "Exec=iriunwebcam" \
        --replace-fail "Categories=Utility" "Categories=AudioVideo;Video;Utility;"

      install -Dm644 \
        usr/lib/x86_64-linux-gnu/spa-0.2/iriunaudio/libspa-iriunaudio.so \
        "$out/lib/spa-0.2/iriunaudio/libspa-iriunaudio.so"
      install -Dm644 usr/share/pipewire/pipewire.conf.d/iriunaudio.conf \
        "$out/share/pipewire/pipewire.conf.d/90-iriunaudio.conf"

      runHook postInstall
    '';

    meta = {
      description = "Use a phone as a wireless webcam";
      homepage = "https://iriun.com";
      license = lib.licenses.unfree;
      platforms = [ "x86_64-linux" ];
      mainProgram = "iriunwebcam";
    };
  };
in
{
  environment.systemPackages = [ iriunWebcam ];

  boot.extraModulePackages = [ v4l2loopback ];
  boot.kernelModules = [ "v4l2loopback" ];
  boot.extraModprobeConfig = ''
    options v4l2loopback devices=1 video_nr=0 exclusive_caps=1 card_label="Iriun Webcam"
  '';

  users.users.meow.extraGroups = [ "video" ];
  services.avahi.enable = true;
}
