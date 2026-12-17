//@ pragma UseQApplication

import QtQuick
import Quickshell
import Quickshell.Io
import qs.modules
import qs.services

ShellRoot {
    Variants {
        model: Quickshell.screens

        Bar {}
    }

    Launcher {
        id: launcher
    }

    NotifPopups {}

    NotifCenter {}

    Osd {}

    Mixer {}

    Homelab {}

    IpcHandler {
        target: "launcher"

        function apps(): void {
            launcher.open("apps");
        }

        function clip(): void {
            launcher.open("clip");
        }

        function power(): void {
            launcher.open("power");
        }
    }

    IpcHandler {
        target: "mixer"

        function toggle(): void {
            Audio.mixerOpen = !Audio.mixerOpen;
        }
    }

    IpcHandler {
        target: "notifs"

        function toggle(): void {
            Notifs.centerOpen = !Notifs.centerOpen;
        }

        function clear(): void {
            Notifs.clear();
        }
    }
}
