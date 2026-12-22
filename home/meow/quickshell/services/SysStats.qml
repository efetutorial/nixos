pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property int cpu
    property int mem
    property var prev: [0, 0]

    FileView {
        id: stat
        path: "/proc/stat"
        blockLoading: true
    }

    FileView {
        id: meminfo
        path: "/proc/meminfo"
        blockLoading: true
    }

    Timer {
        interval: 2000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: {
            stat.reload();
            meminfo.reload();

            const cpu = stat.text().split("\n", 1)[0].match(/\d+/g).map(Number);
            const idle = cpu[3] + cpu[4];
            const total = cpu.reduce((a, b) => a + b);
            root.cpu = Math.round(100 * (1 - (idle - root.prev[0]) / (total - root.prev[1])));
            root.prev = [idle, total];

            const [memTotal, , memAvailable] = meminfo.text().match(/\d+/g);
            root.mem = Math.round(100 * (1 - memAvailable / memTotal));
        }
    }
}
