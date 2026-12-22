import QtQuick

Txt {
    id: button

    signal clicked

    MouseArea {
        anchors.fill: parent
        onClicked: button.clicked()
    }
}
