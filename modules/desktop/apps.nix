{ pkgs, ... }:

{
  environment.etc."xdg/bat/config".text = ''
    --plain
    --theme=gruvbox-dark
  '';

  environment.etc."xdg/bottom/bottom.toml".text = ''
    [flags]
    basic = true
  '';

  environment.etc."xdg/atuin/config.toml".text = ''
    update_check = false
    style = "compact"
  '';

  environment.etc."xdg/swappy/config".text = ''
    [Default]
    save_dir=/tmp/screenshots
    paint_mode=arrow
    early_exit=true
  '';

  environment.etc."xdg/tig/config".text = ''
    set line-graphics = utf-8
    set tab-size = 4
    color cursor 15 blue
    set main-view = date:relative id:yes author:full commit-title:yes,graph,refs,overflow=no
  '';

  environment.etc."xdg/swaync/config.json".text = ''
    {
      "image-visibility": "when-available",
      "hide-on-clear": true,
      "positionY": "bottom"
    }
  '';

  environment.etc."xdg/swayr/config.toml".text = ''
    [focus]
    lockin_delay = 0
  '';
  environment.etc."xdg/kdeglobals".source =
    "${pkgs.kdePackages.breeze}/share/color-schemes/BreezeDark.colors";

}
