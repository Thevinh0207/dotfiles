import QtQuick

Rectangle {
    id: sw
    property bool checked: false
    signal toggled()

    width: 36
    height: 18
    radius: 9
    color: checked ? "#4a4a4a" : "#1f1f28"
    border.width: activeFocus ? 1 : 0
    border.color: "#727169"
    activeFocusOnTab: true

    Rectangle {
        width: 12
        height: 12
        radius: 6
        y: 3
        x: sw.checked ? sw.width - width - 3 : 3
        color: sw.checked ? "#dcd7ba" : "#54546d"
        Behavior on x { NumberAnimation { duration: 150; easing.type: Easing.OutCubic } }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked: sw.toggled()
    }

    Keys.onReturnPressed: sw.toggled()
    Keys.onEnterPressed: sw.toggled()
    Keys.onSpacePressed: sw.toggled()
}
