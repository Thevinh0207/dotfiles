import QtQuick

Rectangle {
    id: row
    property string icon
    property string title
    property string sub
    property color subColor: "#54546d"
    property bool active: false
    property bool busy: false
    signal clicked()
    signal rightClicked()

    width: 360
    height: 48
    radius: 12
    color: (row.active || area.containsMouse) ? "#2a2a37" : "#1f1f28"
    border.width: activeFocus ? 1 : 0
    border.color: "#4a4a4a"
    activeFocusOnTab: true

    Text {
        id: iconText
        anchors.left: parent.left
        anchors.leftMargin: 16
        anchors.verticalCenter: parent.verticalCenter
        width: 20
        horizontalAlignment: Text.AlignHCenter
        text: row.icon
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 15
        color: row.active ? "#dcd7ba" : "#54546d"
    }

    Column {
        anchors.left: iconText.right
        anchors.leftMargin: 14
        anchors.right: parent.right
        anchors.rightMargin: 44
        anchors.verticalCenter: parent.verticalCenter
        spacing: 2

        Text {
            width: parent.width
            text: row.title
            elide: Text.ElideRight
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 12
            color: row.active ? "#dcd7ba" : "#c8c093"
        }

        Text {
            width: parent.width
            visible: row.sub !== ""
            text: row.sub
            elide: Text.ElideRight
            font.family: "JetBrainsMono Nerd Font"
            font.pixelSize: 10
            color: row.subColor
        }
    }

    Text {
        anchors.right: parent.right
        anchors.rightMargin: 16
        anchors.verticalCenter: parent.verticalCenter
        visible: row.busy
        text: "\uf110"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 12
        color: "#c8c093"
        RotationAnimator on rotation {
            from: 0
            to: 360
            duration: 1000
            loops: Animation.Infinite
            running: row.busy
        }
    }

    Text {
        anchors.right: parent.right
        anchors.rightMargin: 16
        anchors.verticalCenter: parent.verticalCenter
        visible: !row.busy && row.active
        text: "\uf00c"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 12
        color: "#c8c093"
    }

    Rectangle {
        visible: row.active
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.leftMargin: 12
        anchors.rightMargin: 12
        height: 2
        color: "#4a4a4a"
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        cursorShape: Qt.PointingHandCursor
        onClicked: (mouse) => {
            if (mouse.button === Qt.RightButton) row.rightClicked()
            else row.clicked()
        }
    }

    Keys.onReturnPressed: row.clicked()
    Keys.onEnterPressed: row.clicked()
    Keys.onSpacePressed: row.clicked()
    Keys.onDeletePressed: row.rightClicked()
}
