import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs.services

RowLayout {
    id: row

    required property PwNode node
    property string label: (node.isStream ? node.properties["application.name"] : node.nickname) || node.description || node.name
    property bool selected: false

    signal picked

    readonly property bool muted: node.audio?.muted ?? false
    readonly property real volume: node.audio?.volume ?? 0

    implicitHeight: Theme.barHeight
    spacing: Theme.pad

    TextButton {
        Layout.preferredWidth: Theme.cols(24)
        text: `${row.selected ? "*" : " "} ${row.label}`
        color: row.selected ? Theme.accent : row.muted ? Theme.fgDim : Theme.fg
        onClicked: row.picked()
    }

    Item {
        Layout.fillWidth: true
        Layout.fillHeight: true

        VolumeBar {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width
            value: row.volume
            muted: row.muted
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
