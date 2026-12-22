pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import qs.services

Row {
    spacing: Theme.pad
    visible: SystemTray.items.values.length > 0

    Repeater {
        model: SystemTray.items

        IconImage {
            id: entry

            required property SystemTrayItem modelData

            implicitSize: Theme.fontSize
            height: Theme.barHeight
            source: modelData.icon

            QsMenuAnchor {
                id: menu
                menu: entry.modelData.menu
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
