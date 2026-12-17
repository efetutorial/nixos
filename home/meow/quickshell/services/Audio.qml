pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Pipewire

Singleton {
    id: root

    property bool mixerOpen: false

    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property bool muted: sink?.audio?.muted ?? true
    readonly property int volume: Math.round((sink?.audio?.volume ?? 0) * 100)

    readonly property list<PwNode> nodes: Pipewire.nodes.values.filter(n => n.audio)
    readonly property list<PwNode> sinks: nodes.filter(n => n.isSink && !n.isStream)
    readonly property list<PwNode> sources: nodes.filter(n => !n.isSink && !n.isStream)
    readonly property list<PwNode> streams: nodes.filter(n => n.isSink && n.isStream)

    function nudge(delta: real, node: PwNode): void {
        const target = node ?? sink;
        if (target?.audio)
            target.audio.volume = Math.max(0, Math.min(1, target.audio.volume + delta));
    }

    function toggleMute(node: PwNode): void {
        const target = node ?? sink;
        if (target?.audio)
            target.audio.muted = !target.audio.muted;
    }

    PwObjectTracker {
        objects: root.mixerOpen ? root.nodes : [Pipewire.defaultAudioSink]
    }
}
