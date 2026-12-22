pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import qs.components
import qs.services

PanelWindow {
    id: root

    property string mode: "apps"
    property list<var> entries
    property var clips: []
    property int current: 0

    readonly property string home: Quickshell.env("HOME")
    readonly property string prompt: ({ apps: "run", clip: "clip", power: "power" })[mode]
    readonly property var apps: DesktopEntries.applications.values
        .filter(e => !e.noDisplay)
        .sort((a, b) => a.name.localeCompare(b.name))
        .map(e => ({ text: e.name, sub: e.genericName, icon: e.icon, exec: () => spawn(/^[A-Za-z0-9._-]+$/.test(e.id) ? [`${e.id}.desktop`] : e.command) }))
    readonly property var power: [["lock", "loginctl lock-session"], ["logout", "uwsm stop"], ["reboot", "systemctl reboot"], ["poweroff", "systemctl poweroff"]]
        .map(([text, sub]) => ({ text, sub, exec: () => Quickshell.execDetached(sub.split(" ")) }))

    onAppsChanged: if (visible && mode === "apps")
        refresh()

    function open(m: string): void {
        if (visible && mode === m) {
            close();
            return;
        }
        mode = m;
        input.text = "";
        visible = true;
        input.forceActiveFocus();
        if (m === "clip")
            run(clipProc, ["cliphist", "list"]);
        refresh();
    }

    function close(): void {
        visible = false;
        fdProc.running = false;
        entries = [];
    }

    function run(proc: Process, cmd: list<string>): void {
        proc.running = false;
        proc.command = cmd;
        proc.running = true;
    }

    function spawn(cmd: list<string>): void {
        Quickshell.execDetached(["uwsm", "app", "--", ...cmd]);
    }

    function boundary(t: string, i: int): bool {
        return i === 0 || /[\s\-_.\/]/.test(t[i - 1]);
    }

    function score(q: string, t: string): real {
        const at = t.indexOf(q);
        if (at >= 0)
            return 10000 + (at === 0 ? 200 : boundary(t, at) ? 100 : 0) - Math.min(at, 99) - Math.min(t.length, 99) / 100;
        let s = 0;
        let last = -1;
        for (const c of q) {
            const i = t.indexOf(c, last + 1);
            if (i < 0)
                return -1;
            s += 10 + (i === last + 1 ? 20 : 0) + (boundary(t, i) ? 30 : 0) - Math.min(i - last - 1, 10);
            last = i;
        }
        return s;
    }

    function fuzzy(q: string, t: string): real {
        let total = 0;
        for (const tok of q.split(/\s+/).filter(Boolean)) {
            const s = score(tok, t);
            if (s < 0)
                return -1;
            total += s;
        }
        return total;
    }

    function rank(items: var, q: string): var {
        return items
            .map((x, i) => ({ x, i, s: fuzzy(q, x.text.toLowerCase()) }))
            .filter(r => r.s >= 0)
            .sort((a, b) => b.s - a.s || a.i - b.i)
            .map(r => r.x);
    }

    function refresh(): void {
        current = 0;
        const q = input.text.trim().toLowerCase();

        if (mode === "apps" && /^[\/=]/.test(q)) {
            entries = [];
            if (q.length > 1 && q[0] === "/")
                debounce.restart();
            else if (q.length > 1)
                run(calcProc, ["qalc", "-t", input.text.trim().slice(1)]);
            return;
        }

        entries = rank({ apps, clip: clips, power }[mode], q).slice(0, mode === "clip" ? 100 : 50);
    }

    function activate(): void {
        const entry = entries[current];
        if (!entry)
            return;
        entry.exec();
        close();
    }

    function step(delta: int): void {
        if (entries.length > 0)
            current = (current + delta + entries.length) % entries.length;
    }

    visible: false
    screen: Focus.screen
    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    WlrLayershell.namespace: "qs-launcher"

    Timer {
        id: debounce
        interval: 120
        onTriggered: root.run(fdProc, ["fd", "--fixed-strings", "--max-results", "60", "--", input.text.trim().slice(1), root.home])
    }

    Process {
        id: fdProc
        stdout: StdioCollector {
            onStreamFinished: root.entries = text.split("\n").filter(Boolean).map(path => ({
                text: path.replace(root.home, "~"),
                exec: () => root.spawn(["xdg-open", path])
            }))
        }
    }

    Process {
        id: calcProc
        stdout: StdioCollector {
            onStreamFinished: {
                const result = text.trim();
                root.entries = result ? [{ text: result, sub: "copy", exec: () => Quickshell.execDetached(["wl-copy", result]) }] : [];
            }
        }
    }

    Process {
        id: clipProc
        stdout: StdioCollector {
            onStreamFinished: {
                root.clips = text.split("\n").filter(Boolean).map(raw => {
                    const text = raw.slice(raw.indexOf("\t") + 1);
                    return { text, exec: () => Quickshell.execDetached(["sh", "-c", "printf '%s' \"$1\" | cliphist decode | wl-copy", "sh", raw]) };
                });
                root.refresh();
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: root.close()
    }

    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        y: parent.height / 5
        width: Theme.cols(80)
        height: column.implicitHeight + 2
        color: Theme.bg
        border.color: Theme.accent
        radius: Theme.radius

        MouseArea {
            anchors.fill: parent
        }

        ColumnLayout {
            id: column
            anchors.fill: parent
            anchors.margins: 1
            spacing: 0

            RowLayout {
                Layout.margins: Theme.pad
                spacing: Theme.pad

                Txt {
                    text: `${root.prompt} >`
                    color: Theme.accent
                }

                TextInput {
                    id: input
                    Layout.fillWidth: true
                    color: Theme.fgBright
                    selectionColor: Theme.accent
                    selectedTextColor: Theme.bg
                    font.family: Theme.font
                    font.pixelSize: Theme.fontSize
                    renderType: Text.NativeRendering
                    cursorDelegate: Rectangle {
                        width: Theme.fontSize / 2
                        color: Theme.fg
                    }
                    onTextChanged: root.refresh()

                    Keys.onPressed: event => {
                        const ctrl = event.modifiers & Qt.ControlModifier;
                        if (event.key === Qt.Key_Escape)
                            root.close();
                        else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)
                            root.activate();
                        else if (event.key === Qt.Key_Down || event.key === Qt.Key_Tab || ctrl && (event.key === Qt.Key_N || event.key === Qt.Key_J))
                            root.step(1);
                        else if (event.key === Qt.Key_Up || event.key === Qt.Key_Backtab || ctrl && (event.key === Qt.Key_P || event.key === Qt.Key_K))
                            root.step(-1);
                        else
                            return;
                        event.accepted = true;
                    }
                }

                Txt {
                    text: `${root.entries.length}`
                    color: Theme.fgDim
                }
            }

            Rectangle {
                Layout.fillWidth: true
                implicitHeight: 1
                color: Theme.line
                visible: list.count > 0
            }

            ListView {
                id: list
                Layout.fillWidth: true
                Layout.preferredHeight: Math.min(count, 12) * Theme.barHeight
                Layout.bottomMargin: count > 0 ? Theme.pad / 2 : 0
                Layout.topMargin: count > 0 ? Theme.pad / 2 : 0
                clip: true
                boundsBehavior: Flickable.StopAtBounds
                highlightMoveDuration: 0
                currentIndex: root.current
                model: root.entries

                delegate: Rectangle {
                    id: row

                    required property var modelData
                    required property int index
                    readonly property bool selected: index === root.current

                    width: ListView.view.width
                    height: Theme.barHeight
                    color: selected ? Theme.accent : "transparent"

                    RowLayout {
                        anchors.fill: parent
                        anchors.leftMargin: Theme.pad
                        anchors.rightMargin: Theme.pad
                        spacing: Theme.pad

                        IconImage {
                            visible: row.modelData.icon !== undefined
                            implicitSize: Theme.fontSize
                            source: row.modelData.icon ? Quickshell.iconPath(row.modelData.icon, "application-x-executable") : ""
                        }

                        Txt {
                            Layout.fillWidth: true
                            text: row.modelData.text
                            color: row.selected ? Theme.bg : Theme.fg
                        }

                        Txt {
                            visible: !!row.modelData.sub
                            Layout.maximumWidth: Theme.cols(30)
                            text: row.modelData.sub ?? ""
                            color: row.selected ? Theme.bg : Theme.fgDim
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            root.current = row.index;
                            root.activate();
                        }
                    }
                }
            }
        }
    }
}
