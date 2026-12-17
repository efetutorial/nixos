pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland
import qs.components
import qs.services

PanelWindow {
    id: bar

    required property var modelData
    readonly property HyprlandMonitor monitor: Hyprland.monitorFor(modelData)
    readonly property HyprlandToplevel focused: {
        const t = Hyprland.activeToplevel;
        return t?.workspace === monitor?.activeWorkspace ? t : null;
    }

    screen: modelData
    anchors {
        top: true
        left: true
        right: true
    }
    implicitHeight: Theme.barHeight
    color: Theme.bg
    WlrLayershell.namespace: "qs-bar"

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }

    RowLayout {
        anchors.fill: parent
        anchors.rightMargin: Theme.pad
        spacing: Theme.pad

        Txt {
            Layout.leftMargin: Theme.pad
            text: `[${Quickshell.env("USER")}]`
            color: Theme.accent
        }

        Workspaces {
            monitor: bar.monitor
        }

        Sep {
            visible: title.text !== ""
        }

        Txt {
            id: title
            Layout.fillWidth: true
            text: bar.focused?.title ?? ""
        }

        Media {
            Layout.maximumWidth: Theme.cols(40)
        }

        Sep {}

        Tray {
            window: bar
        }

        Sep {
            visible: Notifs.history.length > 0
        }

        Txt {
            visible: Notifs.history.length > 0
            text: `󰂚 ${Notifs.history.length}`
            color: Notifs.centerOpen ? Theme.accent : Theme.yellow

            MouseArea {
                anchors.fill: parent
                onClicked: Notifs.centerOpen = !Notifs.centerOpen
            }
        }

        Sep {}

        Txt {
            text: ` ${SysStats.cpu}%`
            color: Theme.heat(SysStats.cpu, 70, 90)
        }

        Txt {
            text: ` ${SysStats.mem}%`
            color: Theme.heat(SysStats.mem, 70, 90)
        }

        Sep {}

        Txt {
            text: Audio.muted ? "󰝟 mute" : `󰕾 ${Audio.volume}%`
            color: Audio.mixerOpen ? Theme.accent : Audio.muted ? Theme.fgDim : Theme.fg

            MouseArea {
                anchors.fill: parent
                acceptedButtons: Qt.LeftButton | Qt.RightButton
                onClicked: event => event.button === Qt.RightButton ? Audio.toggleMute() : Audio.mixerOpen = !Audio.mixerOpen
                onWheel: event => Audio.nudge(event.angleDelta.y > 0 ? 0.05 : -0.05)
            }
        }

        Sep {}

        Txt {
            text: Qt.formatDateTime(clock.date, "dd.MM.yyyy HH:mm")
            color: Theme.fgBright
        }
    }
}
