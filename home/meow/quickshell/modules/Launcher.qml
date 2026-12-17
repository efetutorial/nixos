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
    property list<string> clips
    property int current: 0

    readonly property int maxRows: 12
    readonly property int appLimit: 50
    readonly property int fileLimit: 60
    readonly property int clipLimit: 100

    readonly property string query: input.text
    readonly property string prompt: ({ apps: "run", clip: "clip", power: "power" })[mode]
    readonly property list<var> power: [
        { text: "lock", sub: "loginctl lock-session", cmd: ["loginctl", "lock-session"] },
        { text: "logout", sub: "uwsm stop", cmd: ["uwsm", "stop"] },
        { text: "reboot", sub: "systemctl reboot", cmd: ["systemctl", "reboot"] },
        { text: "poweroff", sub: "systemctl poweroff", cmd: ["systemctl", "poweroff"] }
    ]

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

    function matches(q: string, ...fields): int {
        const hay = [].concat(...fields).filter(Boolean).map(f => `${f}`.toLowerCase());
        if (hay[0]?.startsWith(q))
            return 0;
        if (hay[0]?.includes(q))
            return 1;
        return hay.slice(1).some(f => f.includes(q)) ? 2 : -1;
    }

    function refresh(): void {
        current = 0;
        const q = query.trim().toLowerCase();

        if (mode === "power") {
            entries = power.filter(p => p.text.includes(q)).map(p => ({ text: p.text, sub: p.sub, exec: () => Quickshell.execDetached(p.cmd) }));
            return;
        }

        if (mode === "clip") {
            entries = clips
                .filter(l => l.toLowerCase().includes(q))
                .slice(0, root.clipLimit)
                .map(l => ({ text: l.slice(l.indexOf("\t") + 1), exec: () => Quickshell.execDetached(["sh", "-c", "printf '%s' \"$1\" | cliphist decode | wl-copy", "sh", l]) }));
            return;
        }

        if (q.startsWith("/")) {
            entries = [];
            if (q.length > 1)
                debounce.restart();
            return;
        }

        if (q.startsWith("=")) {
            entries = [];
            if (q.length > 1)
                run(calcProc, ["qalc", "-t", query.trim().slice(1)]);
            return;
        }

        entries = DesktopEntries.applications.values
            .filter(e => !e.noDisplay)
            .map(e => ({ e, score: matches(q, e.name, e.genericName, e.keywords, e.comment) }))
            .filter(x => x.score >= 0)
            .sort((a, b) => a.score - b.score || a.e.name.localeCompare(b.e.name))
            .slice(0, root.appLimit)
            .map(({ e }) => ({ text: e.name, sub: e.genericName, icon: e.icon, exec: () => root.spawn(/^[A-Za-z0-9._-]+$/.test(e.id) ? [`${e.id}.desktop`] : e.command) }));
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

    Connections {
        target: DesktopEntries

        function onApplicationsChanged(): void {
            if (root.visible && root.mode === "apps")
                root.refresh();
        }
    }

    Timer {
        id: debounce
        interval: 120
        onTriggered: root.run(fdProc, ["fd", "--fixed-strings", "--max-results", `${root.fileLimit}`, "--", root.query.trim().slice(1), Quickshell.env("HOME")])
    }

    Process {
        id: fdProc
        stdout: StdioCollector {
            onStreamFinished: root.entries = text.split("\n").filter(Boolean).map(path => ({
                text: path.replace(Quickshell.env("HOME"), "~"),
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
                root.clips = text.split("\n").filter(Boolean);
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
                Layout.preferredHeight: Math.min(count, root.maxRows) * Theme.barHeight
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
