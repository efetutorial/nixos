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
          builtins.replaceStrings [ "ln -sn " ] [ "cp -rL --no-preserve=mode " ] (
            builtins.readFile old.stageModules
          )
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
    atuin
    bat
    bfs
    bottom
    btop
    direnv
    nix-direnv
    fastfetch
    hyfetch
    inputs.areofyl-fetch.packages.${system}.default
    figlet
    toilet
    cowsay
    file
    htop
    lm_sensors
    nvtopPackages.nvidia
    ripgrep
    tig
    yazi
    zsh
    vim
    neovim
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
    kdePackages.dolphin
    kdePackages.ark
    kdePackages.kde-cli-tools
    kdePackages.kio
    kdePackages.kio-extras
    kdePackages.breeze
    kdePackages.plasma-integration
    kdePackages.ffmpegthumbs
    kdePackages.qtsvg
    kdePackages.kdeconnect-kde
    emacsPackages.kdeconnect
    haruna
    librewolf
    discord
    discord-ptb-fixed
    telegram-desktop
    spotify
    spotify-player
    obsidian
    readest
    libreoffice
    pavucontrol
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
    openrgb
    polychromatic
    tea
    clonehero
    yarg
    pcsx2
    sbctl
    inputs.helium.packages.x86_64-linux.default
  ];
}
