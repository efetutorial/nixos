import QtQuick
import QtQuick.Layouts
import qs.services

RowLayout {
    id: row

    required property var modelData
    readonly property real ping: modelData.ping
    readonly property real uptime: modelData.uptime

    spacing: 0

    StatusDot {
        status: row.modelData.status
    }

    Txt {
        Layout.fillWidth: true
        text: ` ${row.modelData.name}`
        color: row.modelData.status === 0 ? Theme.red : Theme.fg
    }

    Txt {
        text: (row.ping < 0 ? "-" : row.ping < 1 ? "<1ms" : `${row.ping < 10 ? row.ping.toFixed(1) : Math.round(row.ping)}ms`).padStart(7)
        color: Theme.fgDim
    }

    Txt {
        text: (row.uptime < 0 ? "-" : `${row.uptime.toFixed(2)}%`).padStart(8)
        color: row.uptime < 0 ? Theme.fgDim : row.uptime < 99 ? Theme.red : row.uptime < 99.9 ? Theme.yellow : Theme.fg
    }
}
