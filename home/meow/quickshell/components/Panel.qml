import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.services

PanelWindow {
    id: panel

    required property string name
    property alias title: title.text
    property alias actions: actions.data
    default property alias content: column.data

    signal dismissed

    screen: Focus.screen
    anchors {
        top: true
        right: true
    }
    margins {
        top: Theme.pad
        right: Theme.pad
        bottom: Theme.pad
    }
    exclusionMode: ExclusionMode.Normal
    implicitHeight: column.implicitHeight + 2 * Theme.pad
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    WlrLayershell.namespace: `qs-${name}`

    Rectangle {
        anchors.fill: parent
        focus: true
        Keys.onEscapePressed: panel.dismissed()
        color: Theme.bg
        border.color: Theme.line
        radius: Theme.radius

        ColumnLayout {
            id: column
            anchors.fill: parent
            anchors.margins: Theme.pad
            spacing: 0

            RowLayout {
                Txt {
                    id: title
                    Layout.fillWidth: true
                    color: Theme.accent
                }

                RowLayout {
                    id: actions
                }

                TextButton {
                    text: "[x]"
                    color: Theme.fgDim
                    onClicked: panel.dismissed()
                }
            }
        }
    }
}
