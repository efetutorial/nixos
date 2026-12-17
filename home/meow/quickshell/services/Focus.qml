pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

Singleton {
    id: root

    readonly property var screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
    property var lastFocused: ({})

    function lastIn(workspace: HyprlandWorkspace): HyprlandToplevel {
        const windows = workspace.toplevels.values;
        return windows.find(t => t.activated) ?? windows.find(t => t === lastFocused[workspace.id]) ?? windows[windows.length - 1] ?? null;
    }

    Connections {
        target: Hyprland

        function onActiveToplevelChanged(): void {
            const t = Hyprland.activeToplevel;
            if (t?.workspace)
                root.lastFocused = Object.assign({}, root.lastFocused, { [t.workspace.id]: t });
        }
    }
}
