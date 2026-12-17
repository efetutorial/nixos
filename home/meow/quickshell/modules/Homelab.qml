import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import qs.components
import qs.services

PanelWindow {
    id: root

    screen: [Config.secondaryOutput, Config.primaryOutput].map(name => Quickshell.screens.find(s => s.name === name)).find(Boolean) ?? Quickshell.screens[0]
    anchors {
        right: true
        bottom: true
    }
    margins {
        right: 2 * Theme.pad
        bottom: 2 * Theme.pad
    }
    exclusionMode: ExclusionMode.Ignore
    implicitWidth: column.implicitWidth + 2 * Theme.pad
    implicitHeight: column.implicitHeight + 2 * Theme.pad
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Bottom
    WlrLayershell.namespace: "qs-homelab"

    FileView {
        id: hostname
        path: "/proc/sys/kernel/hostname"
        blockLoading: true
    }

    QtObject {
        id: local

        readonly property string name: hostname.text().trim()
        readonly property bool ok: true
        readonly property real cpu: SysStats.cpu
        readonly property real memPercent: SysStats.mem
        readonly property real memUsed: SysStats.memUsed
        readonly property real memTotal: SysStats.memTotal
        readonly property real temp: SysStats.temp
    }

    NodeExporter {
        id: pi
        name: "pi"
        url: Config.nodeExporterUrl
    }

    UptimeKuma {
        id: kuma
        url: Config.uptimeKumaUrl
        slug: Config.uptimeKumaSlug
    }

    Timer {
        interval: 3000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: pi.refresh()
    }

    Timer {
        interval: 30000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: kuma.refresh()
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.bg
        border.color: Theme.line
        radius: Theme.radius

        ColumnLayout {
            id: column
            anchors.fill: parent
            anchors.margins: Theme.pad
            spacing: 0

            Repeater {
                model: [local, pi]

                HostRow {
                    Layout.fillWidth: true
                }
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.topMargin: Theme.pad / 2
                spacing: 0

                Txt {
                    Layout.fillWidth: true
                    text: "services"
                    color: Theme.fgDim
                }

                Txt {
                    text: !kuma.ok ? "kuma unreachable" : kuma.downCount > 0 ? `${kuma.downCount} down` : `${kuma.upCount}/${kuma.monitors.length} up`
                    color: !kuma.ok || kuma.downCount > 0 ? Theme.red : Theme.green
                }
            }

            Rectangle {
                Layout.fillWidth: true
                Layout.bottomMargin: 2
                implicitHeight: 1
                color: Theme.line
            }

            Repeater {
                model: kuma.monitors

                ServiceRow {
                    Layout.fillWidth: true
                }
            }
        }
    }
}
