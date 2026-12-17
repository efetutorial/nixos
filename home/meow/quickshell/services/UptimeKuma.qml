import QtQuick

QtObject {
    id: root

    property string url
    property string slug
    property bool ok: false
    property var monitors: []

    readonly property int upCount: monitors.filter(m => m.status === 1).length
    readonly property int downCount: monitors.filter(m => m.status === 0).length

    function get(path: string, done: var): void {
        const xhr = new XMLHttpRequest();
        xhr.onreadystatechange = () => {
            if (xhr.readyState !== XMLHttpRequest.DONE)
                return;
            try {
                if (xhr.status !== 200)
                    throw xhr.status;
                done(JSON.parse(xhr.responseText));
            } catch (e) {
                root.ok = false;
            }
        };
        xhr.open("GET", `${root.url.replace(/\/$/, "")}${path}`);
        xhr.send();
    }

    function refresh(): void {
        get(`/api/status-page/${root.slug}`, page => {
            const list = [].concat(...(page.publicGroupList ?? []).map(g => g.monitorList));
            get(`/api/status-page/heartbeat/${root.slug}`, beats => {
                root.monitors = list.map(m => {
                    const history = beats.heartbeatList[m.id] ?? [];
                    const last = history[history.length - 1];
                    const uptime = beats.uptimeList[`${m.id}_24`];
                    return {
                        name: m.name,
                        status: last?.status ?? -1,
                        ping: last?.ping ?? -1,
                        msg: last?.msg ?? "",
                        uptime: uptime === undefined ? -1 : 100 * uptime
                    };
                });
                root.ok = true;
            });
        });
    }
}
