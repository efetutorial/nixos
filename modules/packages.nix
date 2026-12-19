{ pkgs, inputs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;

  discord-ptb-fixed =
    let
      unwrapped = pkgs.discord-ptb.unwrappedDiscord;
    in
    pkgs.discord-ptb.override {
      unwrappedDiscord = unwrapped.overrideAttrs (old: {
        stageModules = pkgs.writeShellScript "discord-stage-modules" (
          builtins.replaceStrings [ "ln -sn " ] [ "cp -rL --no-preserve=mode " ] (
            builtins.readFile old.stageModules
          )
        );
      });
    };
in

{
  environment.systemPackages = with pkgs; [
    bfs
    bottom
    btop
    fastfetch
    hyfetch
    inputs.areofyl-fetch.packages.${system}.default
    figlet
    toilet
    cowsay
    file
    htop
    lm_sensors
    nvtop
    ripgrep
    zsh
    vim
    aria2
    unzip
    zip
    unrar
    git
    gh
    nodejs
    pnpm
    python3
    cargo
    rustc
    gcc
    pkg-config
    binutils
    jdk25
    android-tools
    recaf-launcher
    code
    antigravity-ide
    codex
    claude-code
    bind
    nmap
    traceroute
    remmina
    tigervnc
    termius
    qbittorrent
    grim
    slurp
    swappy
    wf-recorder
    libnotify
    kitty
    wl-clipboard
    kdePackages.dolphin
    kdePackages.ark
    kdePackages.kde-cli-tools
    kdePackages.kio
    kdePackages.kio-extras
    kdePackages.breeze
    kdePackages.plasma-integration
    kdePackages.ffmpegthumbs
    kdePackages.qtsvg
    emacsPackages.kdeconnect
    haruna
    librewolf
    discord
    discord-ptb-fixed
    inputs.discord-phoenix.packages.${system}.default
    telegram-desktop
    spotify
    spotify-player
    obsidian
    readest
    libreoffice
    pavucontrol
    snapshot
    kdiskmark
    qdiskinfo
    obs-studio
    ffmpeg-full
    kdePackages.kdenlive
    frei0r
    davinci-resolve
    inputs.nixpkgs-audacity.legacyPackages.${system}.audacity
    prismlauncher
    lunar-client
    heroic
    protonplus
    wine
    gamescope
    mangohud
    cemu
    joycond-cemuhook
    osu-lazer-bin
    polychromatic
    tea
    clonehero
    yarg
    pcsx2
    sbctl
    inputs.helium.packages.${system}.default
    epic-games-launcher
    (callPackage ../pkgs/claude-desktop.nix { })
    (callPackage ../pkgs/iriunwebcam.nix { })
    inputs.openanime.packages.${system}.default
  ];
}
