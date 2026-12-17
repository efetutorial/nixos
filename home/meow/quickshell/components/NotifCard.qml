pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Services.Notifications
import qs.services

Rectangle {
    id: card

    required property Notification modelData
    readonly property bool critical: modelData.urgency === NotificationUrgency.Critical

    implicitHeight: body.implicitHeight + 2 * Theme.pad
    color: Theme.bg
    border.color: critical ? Theme.red : Theme.line
    radius: Theme.radius

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        onClicked: event => event.button === Qt.RightButton ? card.modelData.dismiss() : Notifs.activate(card.modelData)
    }

    Column {
        id: body
        anchors.fill: parent
        anchors.margins: Theme.pad
        spacing: 2

        Txt {
            width: parent.width
            text: card.modelData.appName || "notification"
            color: card.critical ? Theme.red : Theme.accent
        }

        Txt {
            width: parent.width
            text: card.modelData.summary
            color: Theme.fgBright
        }

        Txt {
            width: parent.width
            visible: text !== ""
            text: card.modelData.body.replace(/<img\b[^>]*>/gi, "")
            textFormat: Text.StyledText
            wrapMode: Text.Wrap
            maximumLineCount: 6
        }

        Row {
            spacing: Theme.pad
            visible: card.modelData.actions.some(a => a.identifier !== "default")

            Repeater {
                model: card.modelData.actions.filter(a => a.identifier !== "default")

                Txt {
                    required property NotificationAction modelData

                    text: `[${modelData?.text ?? ""}]`
                    color: Theme.cyan

                    MouseArea {
                        anchors.fill: parent
                        onClicked: parent.modelData?.invoke()
                    }
                }
            }
        }
    }
}
