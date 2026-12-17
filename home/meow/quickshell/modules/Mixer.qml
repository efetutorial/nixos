pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Pipewire
import Quickshell.Wayland
import qs.components
import qs.services

PanelWindow {
    visible: Audio.mixerOpen
    screen: Focus.screen
    anchors {
        top: true
        right: true
    }
    margins {
        top: Theme.pad
        right: Theme.pad
    }
    exclusionMode: ExclusionMode.Normal
    implicitWidth: Theme.cols(60)
    implicitHeight: column.implicitHeight + 2 * Theme.pad
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: visible ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None
    WlrLayershell.namespace: "qs-mixer"

    component Section: Txt {
        Layout.topMargin: Theme.pad / 2
        color: Theme.fgDim
    }

    Rectangle {
        anchors.fill: parent
        color: Theme.bg
        border.color: Theme.line
        radius: Theme.radius
        focus: true
        Keys.onEscapePressed: Audio.mixerOpen = false

        ColumnLayout {
            id: column
            anchors.fill: parent
            anchors.margins: Theme.pad
            spacing: 0

            RowLayout {
                Txt {
                    Layout.fillWidth: true
                    text: "mixer"
                    color: Theme.accent
                }

                Txt {
                    text: "[x]"
                    color: Theme.fgDim

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Audio.mixerOpen = false
                    }
                }
            }

            Section {
                text: "output"
            }

            Repeater {
                model: Audio.sinks

                VolumeRow {
                    required property PwNode modelData
                    Layout.fillWidth: true
                    node: modelData
                    selected: modelData === Pipewire.defaultAudioSink
                    onPicked: Pipewire.preferredDefaultAudioSink = modelData
                }
            }

            Section {
                visible: Audio.sources.length > 0
                text: "input"
            }

            Repeater {
                model: Audio.sources

                VolumeRow {
                    required property PwNode modelData
                    Layout.fillWidth: true
                    node: modelData
                    selected: modelData === Pipewire.defaultAudioSource
                    onPicked: Pipewire.preferredDefaultAudioSource = modelData
                }
            }

            Section {
                visible: Audio.streams.length > 0
                text: "apps"
            }

            Repeater {
                model: Audio.streams

                VolumeRow {
                    required property PwNode modelData
                    Layout.fillWidth: true
                    node: modelData
                    label: modelData.properties["application.name"] || modelData.description || modelData.name
                    onPicked: Audio.toggleMute(modelData)
                }
            }
        }
    }
}
