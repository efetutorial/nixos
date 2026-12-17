{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    bat
    eza
    tig
    yazi
  ];

  home.sessionPath = map (path: "${config.home.homeDirectory}/${path}") [
    ".local/bin"
    ".grok/bin"
    ".opencode/bin"
  ];

  home.file.".local/bin/snvim" = {
    source = ./fish/snvim;
    executable = true;
  };

  programs.fish = {
    enable = true;
    shellInit = builtins.readFile ./fish/shell-init.fish;
    interactiveShellInit = ''
      source ${pkgs.vimPlugins.vim-moonfly-colors}/extras/moonfly.fish
      ${builtins.readFile ./fish/interactive.fish}
    '';

    shellAliases = {
      ls = "eza --icons=auto --group-directories-first";
      ll = "eza -l --icons=auto --group-directories-first --git --time-style=relative";
      la = "eza -la --icons=auto --group-directories-first --git --time-style=relative";
      lt = "eza --tree --level=2 --icons=auto --group-directories-first";
    };

    functions.sudo = ''
      if test "$argv[1]" = nvim
          command snvim $argv[2..-1]
      else
          command sudo $argv
      end
    '';
  };

  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    enableBashIntegration = false;
    enableZshIntegration = false;
    flags = [ "--disable-up-arrow" ];
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
    enableBashIntegration = false;
    enableZshIntegration = false;
  };
}
