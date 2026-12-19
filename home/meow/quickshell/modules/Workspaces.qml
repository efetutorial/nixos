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

    Repeater {
        model: ScriptModel {
            values: Hyprland.workspaces.values
                .filter(w => w.id > 0 && w.monitor === root.monitor)
                .sort((a, b) => a.id - b.id)
        }

        Rectangle {
            id: tag

            required property HyprlandWorkspace modelData
            readonly property bool active: root.monitor?.activeWorkspace === modelData
            readonly property list<HyprlandToplevel> windows: modelData.toplevels.values
            readonly property HyprlandToplevel window: Focus.lastIn(modelData)
            readonly property string appId: window?.wayland?.appId || window?.lastIpcObject?.class || ""
            readonly property string icon: {
                if (!appId)
                    return "";
                const title = (window?.title ?? "").toLowerCase();
                const candidates = [
                    DesktopEntries.heuristicLookup(appId)?.icon,
                    appId.replace(/^steam_app_(\d+)$/, "steam_icon_$1"),
                    DesktopEntries.applications.values.find(e => e.name.toLowerCase() === title)?.icon,
                    appId,
                    appId.toLowerCase(),
                ];
                for (const c of candidates) {
                    const p = c ? Quickshell.iconPath(c, true) : "";
                    if (p)
                        return p;
                }
                return Quickshell.iconPath("application-x-executable");
            }

            implicitWidth: content.implicitWidth + 2 * Theme.pad
            implicitHeight: Theme.barHeight
            color: active ? Theme.accent : "transparent"

            Row {
                id: content
                anchors.centerIn: parent
                spacing: Theme.pad / 2

                Txt {
                    anchors.verticalCenter: parent.verticalCenter
                    text: tag.modelData.name
                    color: tag.active ? Theme.bg
                         : tag.modelData.urgent ? Theme.red
                         : tag.windows.length > 0 ? Theme.fg
                         : Theme.fgDim
                }

                IconImage {
                    anchors.verticalCenter: parent.verticalCenter
                    visible: tag.icon !== ""
                    implicitSize: Theme.fontSize
                    source: tag.icon
                }
            }

            MouseArea {
                anchors.fill: parent
                onClicked: tag.modelData.activate()
            }
        }
    }
}
