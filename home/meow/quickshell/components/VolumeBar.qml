import QtQuick
import qs.services

Rectangle {
    property real value
    property bool muted

    implicitHeight: 6
    color: Theme.line

    Rectangle {
        width: parent.width * Math.min(parent.value, 1)
        height: parent.height
        color: parent.muted ? Theme.fgDim : Theme.accent
    }
}
