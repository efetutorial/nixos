pragma Singleton

import Quickshell
import Quickshell.Hyprland

Singleton {
    readonly property var screen: Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0]
}
