import QtQuick
import QtQuick.Layouts
import qs.services

RowLayout {
    id: gauge

    property string label
    property real value: -1
    property string valueText
    readonly property color heat: Theme.heat(value, 70, 90)

    spacing: 0

    Txt {
        text: `${gauge.label} `
        color: Theme.fgDim
    }

    Meter {
        Layout.fillWidth: true
        value: gauge.value
        fill: gauge.heat
    }

    Txt {
        text: ` ${gauge.valueText}`
        color: gauge.heat
    }
}
