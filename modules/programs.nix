{ ... }:

{
  programs.steam.enable = true;

  programs.gamemode = {
    enable = true;
    settings.general.renice = 10;
  };
  users.users.meow.extraGroups = [ "gamemode" ];
  security.pam.loginLimits = [
    {
      domain = "meow";
      type = "-";
      item = "nice";
      value = "-10";
    }
  ];

  programs.kdeconnect.enable = true;

  programs.firefox = {
    enable = true;
    preferences = {
      "ui.systemUsesDarkTheme" = 1;
      "browser.theme.content-theme" = 0;
      "layout.css.prefers-color-scheme.content-override" = 0;
      "media.ffmpeg.vaapi.enabled" = true;
      "media.hardware-video-decoding.force-enabled" = true;
      "media.rdd-ffmpeg.enabled" = true;
      "widget.dmabuf.force-enabled" = true;
      "widget.use-xdg-desktop-portal.file-picker" = 1;
    };
  };

  environment.sessionVariables.MOZ_DISABLE_RDD_SANDBOX = "1";

  xdg.mime.defaultApplications = {
    "inode/directory" = "org.kde.dolphin.desktop";
    "application/x-directory" = "org.kde.dolphin.desktop";
    "image/gif" = "swappy.desktop";
    "image/jpeg" = "swappy.desktop";
    "image/png" = "swappy.desktop";
    "image/webp" = "swappy.desktop";

    "video/mp4" = "org.kde.haruna.desktop";
    "video/x-matroska" = "org.kde.haruna.desktop";
    "video/webm" = "org.kde.haruna.desktop";
    "video/quicktime" = "org.kde.haruna.desktop";
    "video/vnd.avi" = "org.kde.haruna.desktop";
    "video/x-msvideo" = "org.kde.haruna.desktop";
    "video/msvideo" = "org.kde.haruna.desktop";
    "video/avi" = "org.kde.haruna.desktop";
    "video/mpeg" = "org.kde.haruna.desktop";
    "video/ogg" = "org.kde.haruna.desktop";
    "video/mp2t" = "org.kde.haruna.desktop";
    "video/x-ms-wmv" = "org.kde.haruna.desktop";
    "video/x-flv" = "org.kde.haruna.desktop";
    "video/3gpp" = "org.kde.haruna.desktop";
    "video/3gpp2" = "org.kde.haruna.desktop";
    "video/x-matroska-3d" = "org.kde.haruna.desktop";
    "video/x-ogm+ogg" = "org.kde.haruna.desktop";

    "application/zip" = "org.kde.ark.desktop";

    "text/html" = "helium.desktop";
    "application/xhtml+xml" = "helium.desktop";
    "x-scheme-handler/http" = "helium.desktop";
    "x-scheme-handler/https" = "helium.desktop";
    "x-scheme-handler/about" = "helium.desktop";
    "x-scheme-handler/unknown" = "helium.desktop";
  };
}
