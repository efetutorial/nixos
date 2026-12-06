{ pkgs, ... }:

{
  services.flatpak = {
    enable = true;
    remotes = [
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
    ];
    packages = [ "org.vinegarhq.Sober" ];
    uninstallUnmanaged = false;
  };

  # GIO's http(s) support; Java's Desktop.browse (Lunar/Minecraft links) only
  # works when GVfs reports the http scheme.
  services.gvfs.enable = true;

  # Keep wl-copy/wl-paste available under Plasma as well as other sessions.
  environment.systemPackages = [ pkgs.wl-clipboard ];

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

}
