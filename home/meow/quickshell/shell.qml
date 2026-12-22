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

    IpcHandler {
        target: "launcher"

        function open(mode: string): void {
            launcher.open(mode);
        }
    }

    IpcHandler {
        target: "notifs"

        function toggle(): void {
            Notifs.centerOpen = !Notifs.centerOpen;
        }
    }
}
