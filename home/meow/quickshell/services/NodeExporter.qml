import QtQuick

QtObject {
    id: root

    property string url
    property string name
    property bool ok: false
    property real cpu: -1
    property real memUsed
    property real memTotal
    property real temp: NaN
    property real prevBusy: -1
    property real prevTotal: -1

    readonly property real memPercent: memTotal > 0 ? 100 * memUsed / memTotal : -1

    function refresh(): void {
        const xhr = new XMLHttpRequest();
        xhr.onreadystatechange = () => {
            if (xhr.readyState !== XMLHttpRequest.DONE)
                return;
            if (xhr.status === 200)
                root.parse(xhr.responseText);
            else
                root.ok = false;
        };
        xhr.open("GET", root.url);
        xhr.send();
    }

    function parse(text: string): void {
        let total = 0, idle = 0, avail = 0, memTot = 0, t = NaN;
        for (const line of text.split("\n")) {
            if (!line || line[0] === "#")
                continue;
            const sp = line.lastIndexOf(" ");
            const key = line.slice(0, sp);
            const val = Number(line.slice(sp + 1));
            if (key.startsWith("node_cpu_seconds_total{")) {
                total += val;
                if (/mode="(idle|iowait)"/.test(key))
                    idle += val;
            } else if (key === "node_memory_MemTotal_bytes")
                memTot = val;
            else if (key === "node_memory_MemAvailable_bytes")
                avail = val;
            else if (key.startsWith("node_thermal_zone_temp{") && isNaN(t))
                t = val;
        }
        const busy = total - idle;
        if (root.prevTotal >= 0 && total > root.prevTotal)
            root.cpu = Math.max(0, Math.min(100, 100 * (busy - root.prevBusy) / (total - root.prevTotal)));
        root.prevBusy = busy;
        root.prevTotal = total;
        root.memTotal = memTot;
        root.memUsed = memTot - avail;
        root.temp = t;
        root.ok = true;
    }
}
