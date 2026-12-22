import QtQuick
import Quickshell.Services.Mpris
import qs.components
import qs.services

Txt {
    id: root

    readonly property MprisPlayer player: Mpris.players.values.find(p => p.isPlaying) ?? Mpris.players.values[0] ?? null

    visible: !!player?.trackTitle
    text: `${player?.isPlaying ? "" : ""} ${[player?.trackArtist, player?.trackTitle].filter(Boolean).join(" - ")}`
    color: player?.isPlaying ? Theme.fg : Theme.fgDim

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton
        onClicked: event => event.button === Qt.LeftButton ? root.player.togglePlaying() : event.button === Qt.RightButton ? root.player.next() : root.player.previous()
    }
}
