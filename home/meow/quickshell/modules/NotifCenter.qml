pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.components
import qs.services

PanelWindow {
    visible: Notifs.centerOpen
    screen: Focus.screen
    anchors {
        top: true
        right: true
        bottom: true
    }
    margins {
        top: Theme.pad
        right: Theme.pad
        bottom: Theme.pad
    }
    exclusionMode: ExclusionMode.Normal
    implicitWidth: Theme.panelWidth
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    WlrLayershell.namespace: "qs-notification-center"

    Rectangle {
        anchors.fill: parent
        focus: true
        Keys.onEscapePressed: Notifs.centerOpen = false
        color: Theme.bg
        border.color: Theme.line
        radius: Theme.radius

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: Theme.pad
            spacing: Theme.pad

            RowLayout {
                Txt {
                    Layout.fillWidth: true
                    text: `notifications (${Notifs.history.length})`
                    color: Theme.accent
                }

                Txt {
                    text: "[clear]"
                    color: Theme.red

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Notifs.clear()
                    }
                }

                Txt {
                    text: "[x]"
                    color: Theme.fgDim

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Notifs.centerOpen = false
                    }
                }
            }

            ListView {
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                spacing: Theme.pad
                boundsBehavior: Flickable.StopAtBounds
                model: Notifs.history

                delegate: NotifCard {
                    width: ListView.view.width
                }
            }

            Txt {
                visible: Notifs.history.length === 0
                Layout.fillHeight: true
                Layout.alignment: Qt.AlignHCenter
                text: "nothing here"
                color: Theme.fgDim
            }
        }
    }
}
