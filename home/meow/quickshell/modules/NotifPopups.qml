pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Services.Notifications
import Quickshell.Wayland
import qs.components
import qs.services

PanelWindow {
    visible: Notifs.popups.length > 0 && !Notifs.centerOpen
    screen: Focus.screen
    anchors {
        top: true
        right: true
    }
    margins {
        top: Theme.pad
        right: Theme.pad
    }
    exclusionMode: ExclusionMode.Normal
    implicitWidth: Theme.panelWidth
    implicitHeight: stack.implicitHeight
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "qs-notifications"

    Column {
        id: stack
        width: parent.width
        spacing: Theme.pad

        Repeater {
            model: Notifs.popups.slice(0, 5)

            NotifCard {
                id: popup
                width: parent.width

                Timer {
                    running: !popup.critical
                    interval: popup.modelData.expireTimeout > 0 ? popup.modelData.expireTimeout : 5000
                    onTriggered: Notifs.dropPopup(popup.modelData)
                }
            }
        }
    }
}
