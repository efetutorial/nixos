{ ... }:

{
  programs.bat = {
    enable = true;
    config = {
      plain = true;
      theme = "gruvbox-dark";
    };
  };

  programs.swappy = {
    enable = true;
    settings.Default = {
      save_dir = "/tmp/screenshots";
      paint_mode = "arrow";
      early_exit = true;
    };
  };
}
