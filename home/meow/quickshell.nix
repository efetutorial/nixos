{ inputs, pkgs, ... }:

{
  programs.quickshell = {
    enable = true;
    configs.default = inputs.quickshell-config;
    activeConfig = "default";
    systemd.enable = true;
  };

  systemd.user.services.quickshell = {
    Unit = {
      PartOf = [ "graphical-session.target" ];
      X-Restart-Triggers = [ "${inputs.quickshell-config}" ];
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
