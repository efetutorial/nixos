import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs.services

RowLayout {
    id: row

    required property PwNode node
    property string label: node.nickname || node.description || node.name
    property bool selected: false

    signal picked

    readonly property bool muted: node.audio?.muted ?? false
    readonly property real volume: node.audio?.volume ?? 0

    implicitHeight: Theme.barHeight
    spacing: Theme.pad

    Txt {
        Layout.preferredWidth: Theme.cols(24)
        text: `${row.selected ? "*" : " "} ${row.label}`
        color: row.selected ? Theme.accent : row.muted ? Theme.fgDim : Theme.fg

        MouseArea {
            anchors.fill: parent
            onClicked: row.picked()
        }
    }

    Item {
        Layout.fillWidth: true
        Layout.fillHeight: true

        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width
            height: 6
            color: Theme.line

            Rectangle {
                width: parent.width * Math.min(row.volume, 1)
                height: parent.height
                color: row.muted ? Theme.fgDim : Theme.accent
            }
        }

        MouseArea {
            anchors.fill: parent
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onPressed: event => event.button === Qt.RightButton ? Audio.toggleMute(row.node) : set(event.x)
            onPositionChanged: event => pressedButtons & Qt.LeftButton && set(event.x)
            onWheel: event => Audio.nudge(event.angleDelta.y > 0 ? 0.05 : -0.05, row.node)

            function set(x: real): void {
                if (row.node.audio)
                    row.node.audio.volume = Math.max(0, Math.min(1, x / width));
            }
        }
    }

    Txt {
        Layout.preferredWidth: 2 * Theme.fontSize
        horizontalAlignment: Text.AlignRight
        text: row.muted ? "--" : Math.round(row.volume * 100)
        color: row.muted ? Theme.fgDim : Theme.fg
    }
}
