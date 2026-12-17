pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property int cpu
    property int mem
    property real memUsed
    property real memTotal
    property real temp: NaN
    property string tempPath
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

    FileView {
        id: thermal
        path: root.tempPath
        blockLoading: true
    }

    Process {
        running: true
        command: ["sh", "-c", "grep -lxE 'k10temp|zenpower|coretemp' /sys/class/hwmon/*/name | head -1"]
        stdout: StdioCollector {
            onStreamFinished: root.tempPath = text.trim().replace(/name$/, "temp1_input")
        }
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
            root.memTotal = 1024 * kb("MemTotal");
            root.memUsed = root.memTotal - 1024 * kb("MemAvailable");
            root.mem = Math.round(100 * root.memUsed / root.memTotal);

            if (root.tempPath) {
                thermal.reload();
                root.temp = Number(thermal.text()) / 1000;
            }
        }
    }
}
