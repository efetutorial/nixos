import QtQuick
import QtQuick.Layouts
import qs.components
import qs.services

Panel {
    name: "notification-center"
    title: `notifications (${Notifs.history.length})`
    visible: Notifs.centerOpen
    anchors.bottom: true
    implicitWidth: Theme.panelWidth
    onDismissed: Notifs.centerOpen = false

    actions: TextButton {
        text: "[clear]"
        color: Theme.red
        onClicked: Notifs.clear()
    }

    ListView {
        Layout.fillWidth: true
        Layout.fillHeight: true
        Layout.topMargin: Theme.pad
        clip: true
        spacing: Theme.pad
        boundsBehavior: Flickable.StopAtBounds
        model: Notifs.history

        delegate: NotifCard {
            width: ListView.view.width
        }
    }

    Txt {
        visible: Notifs.history.length === 0
        Layout.fillHeight: true
        Layout.topMargin: Theme.pad
        Layout.alignment: Qt.AlignHCenter
        text: "nothing here"
        color: Theme.fgDim
    }
}
