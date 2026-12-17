import QtQuick
import qs.services

Rectangle {
    property real value: -1
    property color fill: Theme.fg

    implicitWidth: Theme.cols(8)
    implicitHeight: 4
    color: Theme.line

    Rectangle {
        width: parent.width * Math.max(0, Math.min(1, parent.value / 100))
        height: parent.height
        color: parent.fill
    }
}
