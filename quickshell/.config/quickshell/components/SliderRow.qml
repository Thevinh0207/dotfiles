import QtQuick

Item {
    id: slider
    property string icon
    property int value: 0
    signal moved(int v)
    signal iconClicked()

    width: 360
    height: 28
    activeFocusOnTab: true

    Text {
        id: sliderIcon
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        width: 28
        text: slider.icon
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 16
        color: slider.activeFocus ? "#dcd7ba" : "#c8c093"

        MouseArea {
            anchors.fill: parent
            onClicked: slider.iconClicked()
        }
    }

    Item {
        id: track
        anchors.left: sliderIcon.right
        anchors.leftMargin: 8
        anchors.right: valueText.left
        anchors.rightMargin: 8
        anchors.verticalCenter: parent.verticalCenter
        height: 20

        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width
            height: 4
            radius: 2
            color: "#1f1f28"
        }

        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width * slider.value / 100
            height: 4
            radius: 2
            color: "#54546d"
        }

        Rectangle {
            x: parent.width * slider.value / 100 - width / 2
            anchors.verticalCenter: parent.verticalCenter
            width: 10
            height: 10
            radius: 5
            color: slider.activeFocus ? "#dcd7ba" : "#c8c093"
        }

        MouseArea {
            id: trackArea
            anchors.fill: parent
            function setFromX(x) {
                slider.moved(Math.max(0, Math.min(100, Math.round(x / trackArea.width * 100))))
            }
            onPressed: (mouse) => setFromX(mouse.x)
            onPositionChanged: (mouse) => setFromX(mouse.x)
        }
    }

    Text {
        id: valueText
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        width: 40
        horizontalAlignment: Text.AlignRight
        text: slider.value + "%"
        font.family: "JetBrainsMono Nerd Font"
        font.pixelSize: 11
        color: "#54546d"
    }

    Keys.onLeftPressed: slider.moved(Math.max(0, slider.value - 5))
    Keys.onRightPressed: slider.moved(Math.min(100, slider.value + 5))
}
