{ osConfig, pkgs, ... }:

let
  settings = pkgs.writeText "quickshell-config.json" (
    builtins.toJSON {
      inherit (osConfig.meow.desktop) primaryOutput secondaryOutput;
      nodeExporterUrl = "http://192.168.1.9:9100/metrics";
      uptimeKumaUrl = "http://192.168.1.9:3001";
      uptimeKumaSlug = "uptime";
    }
  );

  shell = pkgs.runCommandLocal "quickshell-config" { } ''
    cp -r ${./quickshell} $out
    chmod u+w $out
    cp ${settings} $out/config.json
  '';
in
{
  programs.quickshell = {
    enable = true;
    configs.default = shell;
    activeConfig = "default";
    systemd.enable = true;
  };

  systemd.user.services.quickshell = {
    Unit = {
      PartOf = [ "graphical-session.target" ];
      X-Restart-Triggers = [ "${shell}" ];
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
