import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.components
import qs.services

PanelWindow {
    id: root

    function show(): void {
        if (!Audio.sink?.ready)
            return;
        visible = true;
        hide.restart();
    }

    visible: false
    screen: Focus.screen
    anchors.bottom: true
    margins.bottom: 4 * Theme.barHeight
    exclusionMode: ExclusionMode.Ignore
    implicitWidth: content.implicitWidth + 4 * Theme.pad
    implicitHeight: Theme.barHeight + 2 * Theme.pad
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "qs-osd"

    Timer {
        id: hide
        interval: 1200
        onTriggered: root.visible = false
    }

    Connections {
        target: Audio.sink?.audio ?? null

        function onVolumesChanged(): void {
            root.show();
        }

        function onMutedChanged(): void {
            root.show();
        }
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.bg
        border.color: Theme.line
        radius: Theme.radius

        Row {
            id: content
            anchors.centerIn: parent
            spacing: Theme.pad

            Txt {
                width: Theme.cols(2)
                text: Audio.muted ? "󰝟" : "󰕾"
                color: Audio.muted ? Theme.fgDim : Theme.fg
            }

            Rectangle {
                anchors.verticalCenter: parent.verticalCenter
                width: Theme.cols(24)
                height: 6
                color: Theme.line

                Rectangle {
                    width: parent.width * Math.min(Audio.volume, 100) / 100
                    height: parent.height
                    color: Audio.muted ? Theme.fgDim : Theme.accent
                }
            }

            Txt {
                width: Theme.cols(3)
                horizontalAlignment: Text.AlignRight
                text: Audio.volume
            }
        }
    }
}
