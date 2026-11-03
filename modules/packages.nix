{ pkgs, inputs, ... }:

let
  system = pkgs.stdenv.hostPlatform.system;

  # PTB 1.0.224+ native modüllerin gerçek yolunun modül dizini içinde olmasını
  # istiyor; nixpkgs /nix/store'a symlink verdiği için açılmıyor. Kopyala.
  discord-ptb-fixed =
    let
      unwrapped = pkgs.discord-ptb.unwrappedDiscord;
    in
    pkgs.discord-ptb.override {
      unwrappedDiscord = unwrapped.overrideAttrs (old: {
        stageModules = pkgs.writeShellScript "discord-stage-modules" (
          builtins.replaceStrings [ "ln -sn " ] [ "cp -rL --no-preserve=mode " ]
            (builtins.readFile old.stageModules)
        );
      });
    };
in

{
  environment.pathsToLink = [
    "/share/color-schemes"
    "/share/kstyle"
  ];
  environment.systemPackages = with pkgs; [
    fastfetch
    git
    nodejs
    kitty
    kdePackages.dolphin
    haruna
    kdePackages.kde-cli-tools
    kdePackages.kio
    kdePackages.kio-extras
    kdePackages.breeze
    kdePackages.plasma-integration
    kdePackages.ffmpegthumbs
    kdePackages.qtsvg
    codex
    bfs
    atuin
    bat
    bottom
    direnv
    grim
    pavucontrol
    nix-direnv
    ripgrep
    slurp
    swappy
    tig
    libnotify
    wf-recorder
    zsh
    discord
    htop
    unzip
    wine
    python3
    gh
    prismlauncher
    heroic
    obs-studio
    polychromatic
    spotify
    jdk21
    jdk25
    ffmpeg-full
    unrar
    zip
    aria2
    traceroute
    bind
    file
    binutils
    nmap
    vim
    libreoffice
    kdePackages.kdenlive
    frei0r
    davinci-resolve
    inputs.areofyl-fetch.packages.${system}.default
    emacsPackages.kdeconnect
    figlet
    antigravity-ide
    kdePackages.kdeconnect-kde
    termius
    neovim
    librewolf
    code
    lm_sensors
    tigervnc
    toilet
    cowsay
    kdePackages.ark
    openrgb
    discord-ptb-fixed
    btop
    cemu
    joycond-cemuhook
    protonplus
    hyfetch
    obsidian
    gamescope
    yazi
    android-tools
    spotify-player
    nvtopPackages.nvidia
    tigervnc
    readest
    qbittorrent
    remmina
    pnpm
    cargo
    rustc
    gcc
    pkg-config
    telegram-desktop
    recaf-launcher
    mangohud
    kdiskmark
    qdiskinfo
    lunar-client
    inputs.nixpkgs-audacity.legacyPackages.${system}.audacity
    osu-lazer-bin
    claude-code
  ];
}
