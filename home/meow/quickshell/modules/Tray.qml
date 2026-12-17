pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import qs.services

Row {
    id: root

    required property var window

    spacing: Theme.pad
    visible: SystemTray.items.values.length > 0

    Repeater {
        model: SystemTray.items

        Item {
            id: entry

            required property SystemTrayItem modelData

            implicitWidth: Theme.fontSize
            implicitHeight: Theme.barHeight

            IconImage {
                anchors.centerIn: parent
                implicitSize: Theme.fontSize
                source: entry.modelData.icon
            }

            QsMenuAnchor {
                id: menu
                menu: entry.modelData.menu
                anchor.window: root.window
                anchor.item: entry
                anchor.edges: Edges.Bottom
                anchor.gravity: Edges.Bottom
            }

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
                onClicked: event => {
                    if (event.button === Qt.MiddleButton)
                        entry.modelData.secondaryActivate();
                    else if (event.button === Qt.RightButton || entry.modelData.onlyMenu)
                        entry.modelData.hasMenu && menu.open();
                    else
                        entry.modelData.activate();
                }
            }
        }
    }
}
