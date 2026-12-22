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

            const f = stat.text().split("\n", 1)[0].trim().split(/\s+/).slice(1).map(Number);
            const idle = f[3] + f[4];
            const total = f.reduce((a, b) => a + b, 0);
            const [pIdle, pTotal] = root.prev;
            if (pTotal > 0 && total > pTotal)
                root.cpu = Math.round(100 * (1 - (idle - pIdle) / (total - pTotal)));
            root.prev = [idle, total];

            const m = meminfo.text();
            const kb = key => Number(m.match(new RegExp(`^${key}:\\s+(\\d+)`, "m"))[1]);
            root.mem = Math.round(100 * (1 - kb("MemAvailable") / kb("MemTotal")));
        }
    }
}
