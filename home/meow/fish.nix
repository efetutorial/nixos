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
    ".npm-global/bin"
  ];

  xdg.configFile."tig/config".text = ''
    set line-graphics = utf-8
    set tab-size = 4
    color cursor 15 blue
    set main-view = date:relative id:yes author:full commit-title:yes,graph,refs,overflow=no
  '';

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
      if test "$argv[1]" != nvim
          command sudo $argv
          return
      end

      set -l files $argv[2..-1]
      if test "$files[1]" = --
          set -e files[1]
      end

      for file in $files
          if test -e $file; or test -L $file
              test -w $file; and continue
          else
              set -l parent (path dirname -- $file)
              test -w $parent; and test -x $parent; and continue
          end
          SUDO_EDITOR=(command -s nvim) command sudo -e -- $files
          return
      end

      command nvim -- $files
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
