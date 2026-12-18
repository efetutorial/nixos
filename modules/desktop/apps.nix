{ ... }:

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

  services.gvfs.enable = true;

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
}
