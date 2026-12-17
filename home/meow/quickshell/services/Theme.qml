pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: root

    readonly property color bg: "#080808"
    readonly property color bgAlt: "#121212"
    readonly property color line: "#323437"
    readonly property color fg: "#bdbdbd"
    readonly property color fgDim: "#808080"
    readonly property color fgBright: "#e4e4e4"
    readonly property color accent: "#80a0ff"
    readonly property color red: "#ff5d5d"
    readonly property color green: "#8cc85f"
    readonly property color yellow: "#e3c78a"
    readonly property color purple: "#cf87e8"
    readonly property color cyan: "#79dac8"

    readonly property string font: "Terminess Nerd Font Mono"
    readonly property int fontSize: 18
    readonly property int barHeight: 26
    readonly property int pad: 8
    readonly property int radius: 6
    readonly property real panelWidth: cols(44)

    function cols(n: real): real {
        return Math.ceil(n * metrics.averageCharacterWidth);
    }

    function heat(value: real, warn: real, bad: real): color {
        return value >= bad ? red : value >= warn ? yellow : fg;
    }

    FontMetrics {
        id: metrics
        font.family: root.font
        font.pixelSize: root.fontSize
    }
}
