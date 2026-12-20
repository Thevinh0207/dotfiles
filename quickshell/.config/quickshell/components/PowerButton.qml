import QtQuick

Rectangle {
    id: btn
    property string icon
    property string label
    signal activated()

    width: 140
    height: 140
    radius: 18
    color: "transparent"
    activeFocusOnTab: true

    Column {
        anchors.centerIn: parent
        spacing: 12

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: btn.icon
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 44
            color: btn.activeFocus ? "#dcd7ba" : "#54546d"
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: btn.label
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 15
            color: btn.activeFocus ? "#c8c093" : "#54546d"
        }
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onEntered: btn.forceActiveFocus()
        onClicked: btn.activated()
    }

    Keys.onReturnPressed: btn.activated()
    Keys.onEnterPressed: btn.activated()
    Keys.onSpacePressed: btn.activated()
}
