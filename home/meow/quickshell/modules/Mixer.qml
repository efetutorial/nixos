pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell.Services.Pipewire
import qs.components
import qs.services

Panel {
    name: "mixer"
    title: "mixer"
    visible: Audio.mixerOpen
    implicitWidth: Theme.cols(60)
    onDismissed: Audio.mixerOpen = false

    component Group: ColumnLayout {
        id: group

        property string title
        property list<PwNode> nodes
        property PwNode current

        signal picked(node: PwNode)

        visible: nodes.length > 0
        spacing: 0

        Txt {
            Layout.topMargin: Theme.pad / 2
            text: group.title
            color: Theme.fgDim
        }

        Repeater {
            model: group.nodes

            VolumeRow {
                required property PwNode modelData
                Layout.fillWidth: true
                node: modelData
                selected: modelData === group.current
                onPicked: group.picked(modelData)
            }
        }
    }

    Group {
        title: "output"
        nodes: Audio.sinks
        current: Pipewire.defaultAudioSink
        onPicked: node => Pipewire.preferredDefaultAudioSink = node
    }

    Group {
        title: "input"
        nodes: Audio.sources
        current: Pipewire.defaultAudioSource
        onPicked: node => Pipewire.preferredDefaultAudioSource = node
    }

    Group {
        title: "apps"
        nodes: Audio.streams
        onPicked: node => Audio.toggleMute(node)
    }
}
