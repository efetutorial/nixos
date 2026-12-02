{ pkgs, ... }:

{
  home.packages = with pkgs; [
    atuin
    bat
    eza
    tig
    yazi
    zoxide
  ];

  home.file.".local/bin/snvim" = {
    source = ./fish/snvim;
    executable = true;
  };

  programs.fish = {
    enable = true;
    shellInit = builtins.readFile ./fish/shell-init.fish;
    interactiveShellInit = builtins.readFile ./fish/interactive.fish;

    functions.sudo = ''
      if test "$argv[1]" = nvim
          command snvim $argv[2..-1]
      else
          command sudo $argv
      end
    '';
  };
}
