pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import qs.components
import qs.services

Row {
    id: root

    required property HyprlandMonitor monitor

    function icon(window: HyprlandToplevel): string {
        const id = window?.wayland?.appId || window?.lastIpcObject?.class;
        if (!id)
            return "";
        const title = window.title.toLowerCase();
        const name = [
            DesktopEntries.heuristicLookup(id)?.icon,
            id.replace(/^steam_app_(\d+)$/, "steam_icon_$1"),
            DesktopEntries.applications.values.find(e => e.name.toLowerCase() === title)?.icon,
            id,
            id.toLowerCase()
        ].find(n => n && Quickshell.iconPath(n, true));
        return Quickshell.iconPath(name ?? "application-x-executable");
    }

    Repeater {
        model: ScriptModel {
            values: Hyprland.workspaces.values.filter(w => w.id > 0 && w.monitor === root.monitor)
        }

        Rectangle {
            id: tag

            required property HyprlandWorkspace modelData
            readonly property list<HyprlandToplevel> windows: modelData.toplevels.values
            readonly property HyprlandToplevel focused: windows.find(t => t.activated) ?? null
            readonly property HyprlandToplevel window: last?.workspace === modelData ? last : windows[windows.length - 1] ?? null
            property HyprlandToplevel last

            onFocusedChanged: last = focused ?? last
            implicitWidth: content.implicitWidth + 2 * Theme.pad
            implicitHeight: Theme.barHeight
            color: modelData.active ? Theme.accent : "transparent"

            Row {
                id: content
                anchors.centerIn: parent
                spacing: Theme.pad / 2

                Txt {
                    text: tag.modelData.name
                    color: tag.modelData.active ? Theme.bg : tag.modelData.urgent ? Theme.red : tag.window ? Theme.fg : Theme.fgDim
                }

                IconImage {
                    anchors.verticalCenter: parent.verticalCenter
                    visible: source != ""
                    implicitSize: Theme.fontSize
                    source: root.icon(tag.window)
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: tag.modelData.activate()
            }
        }
    }
}
