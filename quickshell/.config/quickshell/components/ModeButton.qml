import QtQuick

Rectangle {
    id: mode
    property string label
    property bool active: false
    signal activated()

    width: 114
    height: 36
    radius: 10
    color: (mode.active || modeArea.containsMouse) ? "#2a2a37" : "#1f1f28"
    border.width: activeFocus ? 1 : 0
    border.color: "#4a4a4a"
    activeFocusOnTab: true

    Text {
        anchors.centerIn: parent
        text: mode.label.toLowerCase()
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 11
        color: mode.active ? "#dcd7ba" : "#54546d"
    }

    Rectangle {
        visible: mode.active
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        height: 2
        color: "#4a4a4a"
    }

    MouseArea {
        id: modeArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: mode.activated()
    }

    Keys.onReturnPressed: mode.activated()
    Keys.onEnterPressed: mode.activated()
    Keys.onSpacePressed: mode.activated()
}
