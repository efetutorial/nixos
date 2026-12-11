{ config, ... }:

{
  programs.plasma = {
    kwin = {
      nightLight = {
        enable = true;
        mode = "constant";
      };
      effects.desktopSwitching.animation = "fade";
    };

    input.mice = [
      {
        name = "Razer Razer Viper V3 Pro";
        vendorId = "1532";
        productId = "00c1";
        accelerationProfile = "none";
      }
    ];

    powerdevil.AC = {
      dimDisplay.enable = false;
      autoSuspend.action = "nothing";
    };

    kscreenlocker = {
      autoLock = false;
      appearance.wallpaper = config.programs.plasma.workspace.wallpaper;
    };

    session.sessionRestore.restoreOpenApplicationsOnLogin = "startWithEmptySession";

    configFile = {
      kdeglobals.General = {
        BrowserApplication = "helium.desktop";
        TerminalApplication = "kitty +open %U";
        TerminalService = "kitty-open.desktop";
      };
      kdeglobals.KDE.AnimationDurationFactor = 0.5;

      kwinrc = {
        Effect-fadedesktop.AnimationDuration = 75;
        Effect-slide.Duration = 75;
        Script-desktopchangeosd.PopupHideDelay = 100;
        Plugins = {
          fadeEnabled = false;
          fadingpopupsEnabled = true;
          fullscreenEnabled = true;
          glideEnabled = false;
          scaleEnabled = true;
        };
      };

      kwinrc.Desktops.Number = 4;
      kwinrc.Desktops.Rows = 2;
      kwinrc.Desktops.Id_1 = "28777d98-e3dc-481d-897c-4d8843c52759";
      kwinrc.Desktops.Id_2 = "1097edd6-8675-4fb7-9604-d9d437ff28e7";
      kwinrc.Desktops.Id_3 = "982c5c82-bb7e-4979-bcdf-235d130caffe";
      kwinrc.Desktops.Id_4 = "ece85bb8-36bf-43ad-b178-70e0af1f8e62";
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/1c2514ba-c1d2-46c5-9b0d-a1523da63583".padding = 4;
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/1c2514ba-c1d2-46c5-9b0d-a1523da63583".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/bd0b1ae6-40a4-4e53-a76b-d0ce4424450f".padding = 4;
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/bd0b1ae6-40a4-4e53-a76b-d0ce4424450f".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/c3365a88-cd59-4803-a453-ec614be06c3c".padding = 4;
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/c3365a88-cd59-4803-a453-ec614be06c3c".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/cac67158-5586-41cb-a1fb-3d97c9fb74d6".padding = 4;
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/cac67158-5586-41cb-a1fb-3d97c9fb74d6".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/fb8cd365-bcbc-45ea-a819-2755d0363fa3".padding = 4;
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/fb8cd365-bcbc-45ea-a819-2755d0363fa3".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/fd5709f0-cc5b-48f6-8e48-d6025c68cc1e".padding = 4;
      kwinrc."Tiling/1097edd6-8675-4fb7-9604-d9d437ff28e7/fd5709f0-cc5b-48f6-8e48-d6025c68cc1e".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/1c2514ba-c1d2-46c5-9b0d-a1523da63583".padding = 4;
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/1c2514ba-c1d2-46c5-9b0d-a1523da63583".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/bd0b1ae6-40a4-4e53-a76b-d0ce4424450f".padding = 4;
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/bd0b1ae6-40a4-4e53-a76b-d0ce4424450f".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/c3365a88-cd59-4803-a453-ec614be06c3c".padding = 4;
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/c3365a88-cd59-4803-a453-ec614be06c3c".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/cac67158-5586-41cb-a1fb-3d97c9fb74d6".padding = 4;
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/cac67158-5586-41cb-a1fb-3d97c9fb74d6".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/fb8cd365-bcbc-45ea-a819-2755d0363fa3".padding = 4;
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/fb8cd365-bcbc-45ea-a819-2755d0363fa3".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/fd5709f0-cc5b-48f6-8e48-d6025c68cc1e".padding = 4;
      kwinrc."Tiling/28777d98-e3dc-481d-897c-4d8843c52759/fd5709f0-cc5b-48f6-8e48-d6025c68cc1e".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/1c2514ba-c1d2-46c5-9b0d-a1523da63583".padding = 4;
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/1c2514ba-c1d2-46c5-9b0d-a1523da63583".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/bd0b1ae6-40a4-4e53-a76b-d0ce4424450f".padding = 4;
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/bd0b1ae6-40a4-4e53-a76b-d0ce4424450f".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/c3365a88-cd59-4803-a453-ec614be06c3c".padding = 4;
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/c3365a88-cd59-4803-a453-ec614be06c3c".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/cac67158-5586-41cb-a1fb-3d97c9fb74d6".padding = 4;
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/cac67158-5586-41cb-a1fb-3d97c9fb74d6".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/fb8cd365-bcbc-45ea-a819-2755d0363fa3".padding = 4;
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/fb8cd365-bcbc-45ea-a819-2755d0363fa3".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/fd5709f0-cc5b-48f6-8e48-d6025c68cc1e".padding = 4;
      kwinrc."Tiling/982c5c82-bb7e-4979-bcdf-235d130caffe/fd5709f0-cc5b-48f6-8e48-d6025c68cc1e".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/1c2514ba-c1d2-46c5-9b0d-a1523da63583".padding = 4;
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/1c2514ba-c1d2-46c5-9b0d-a1523da63583".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/bd0b1ae6-40a4-4e53-a76b-d0ce4424450f".padding = 4;
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/bd0b1ae6-40a4-4e53-a76b-d0ce4424450f".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/c3365a88-cd59-4803-a453-ec614be06c3c".padding = 4;
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/c3365a88-cd59-4803-a453-ec614be06c3c".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/cac67158-5586-41cb-a1fb-3d97c9fb74d6".padding = 4;
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/cac67158-5586-41cb-a1fb-3d97c9fb74d6".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/fb8cd365-bcbc-45ea-a819-2755d0363fa3".padding = 4;
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/fb8cd365-bcbc-45ea-a819-2755d0363fa3".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/fd5709f0-cc5b-48f6-8e48-d6025c68cc1e".padding = 4;
      kwinrc."Tiling/ece85bb8-36bf-43ad-b178-70e0af1f8e62/fd5709f0-cc5b-48f6-8e48-d6025c68cc1e".tiles = "{\"layoutDirection\":\"horizontal\",\"tiles\":[{\"width\":0.25},{\"width\":0.5},{\"width\":0.25}]}";

      kscreenlockerrc.Daemon.Timeout = 0;
      kded5rc.Module-device_automounter.autoload = false;
      kiorc.Confirmations.ConfirmDelete = true;
    };
  };
}
