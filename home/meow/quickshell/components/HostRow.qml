import QtQuick
import QtQuick.Layouts
import qs.services

RowLayout {
    id: host

    required property var modelData

    function gb(bytes: real): string {
        const g = bytes / 1073741824;
        return g >= 10 ? `${Math.round(g)}` : g.toFixed(1);
    }

    spacing: 0

    Txt {
        text: host.modelData.name.padEnd(7)
        font.bold: true
        color: host.modelData.ok ? Theme.fgBright : Theme.red
    }

    Gauge {
        Layout.fillWidth: true
        label: "cpu"
        value: host.modelData.ok ? host.modelData.cpu : -1
        valueText: value < 0 ? "   -" : `${Math.round(value)}%`.padStart(4)
    }

    Txt {
        text: " "
    }

    Gauge {
        Layout.fillWidth: true
        label: "mem"
        value: host.modelData.ok ? host.modelData.memPercent : -1
        valueText: (host.modelData.memTotal > 0 ? `${host.gb(host.modelData.memUsed)}/${host.gb(host.modelData.memTotal)}G` : "-").padEnd(9)
    }

    Txt {
        text: isNaN(host.modelData.temp) ? "   -" : `${Math.round(host.modelData.temp)}°`.padStart(4)
        color: Theme.heat(host.modelData.temp, 70, 85)
    }
}
