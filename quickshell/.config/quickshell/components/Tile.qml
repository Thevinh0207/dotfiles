import QtQuick

Rectangle {
    id: tile
    property string icon
    property string label
    property string sub
    property bool on: false
    property bool hasMenu: false
    signal toggled()

    width: 176
    height: 64
    radius: 14
    color: (tile.on || tileArea.containsMouse) ? "#2a2a37" : "#1f1f28"
    border.width: activeFocus ? 1 : 0
    border.color: "#4a4a4a"
    activeFocusOnTab: true

    Row {
        anchors.left: parent.left
        anchors.leftMargin: 14
        anchors.verticalCenter: parent.verticalCenter
        spacing: 12

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: tile.icon
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 18
            color: tile.on ? "#dcd7ba" : "#54546d"
        }

        Column {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 2

            Text {
                text: tile.label
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 12
                color: tile.on ? "#dcd7ba" : "#c8c093"
            }

            Text {
                width: 100
                text: tile.sub
                elide: Text.ElideRight
                font.family: "JetBrainsMono Nerd Font"
                font.pixelSize: 10
                color: "#54546d"
            }
        }
    }

    Text {
        visible: tile.hasMenu
        anchors.right: parent.right
        anchors.rightMargin: 14
        anchors.verticalCenter: parent.verticalCenter
        text: "\uf054"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 10
        color: "#54546d"
    }

    Rectangle {
        visible: tile.on
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 14
        anchors.rightMargin: 14
        height: 2
        color: "#4a4a4a"
    }

    MouseArea {
        id: tileArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: tile.toggled()
    }

    Keys.onReturnPressed: tile.toggled()
    Keys.onEnterPressed: tile.toggled()
    Keys.onSpacePressed: tile.toggled()
    Keys.onRightPressed: if (tile.hasMenu) tile.toggled()
}
