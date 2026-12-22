{ pkgs, ... }:

{
  programs.quickshell = {
    enable = true;
    configs.default = ./quickshell;
    activeConfig = "default";
    systemd.enable = true;
  };

  systemd.user.services.quickshell = {
    Unit = {
      PartOf = [ "graphical-session.target" ];
      X-Restart-Triggers = [ "${./quickshell}" ];
    };
    Service = {
      Slice = "session.slice";
      Environment = [ "QT_QUICK_BACKEND=software" ];
    };
  };

  home.packages = with pkgs; [
    fd
    libqalculate
  ];
}
