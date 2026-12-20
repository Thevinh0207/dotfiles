import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import "components"

PanelWindow {
    id: menu
    visible: false
    color: "#55000000"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    WlrLayershell.namespace: "powermenu"

    property int selected: 0

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    function run(cmd) {
        menu.visible = false
        Quickshell.execDetached(cmd)
    }

    onVisibleChanged: {
        if (visible) {
            lockBtn.forceActiveFocus()
        }
    }

    IpcHandler {
        target: "power"

        function toggle(): void {
            menu.visible = !menu.visible
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: menu.visible = false
    }

    Rectangle {
        anchors.centerIn: parent
        width: buttons.width + 64
        height: buttons.height + 64
        radius: 24
        color: "#16161d"
        border.color: "#2a2a37"
        border.width: 1

        MouseArea {
            anchors.fill: parent
        }

        Rectangle {
            x: buttons.x + menu.selected * 156
            y: buttons.y
            width: 140
            height: 140
            radius: 18
            color: "#1f1f28"

            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
                anchors.leftMargin: 20
                anchors.rightMargin: 20
                height: 2
                color: "#4a4a4a"
            }

            Behavior on x {
                NumberAnimation {
                    duration: 150
                    easing.type: Easing.OutCubic
                }
            }
        }

        Row {
            id: buttons
            anchors.centerIn: parent
            spacing: 16

            Keys.onEscapePressed: menu.visible = false

            PowerButton {
                id: lockBtn
                icon: "\uf023"
                label: "lock"
                onActivated: menu.run(["loginctl", "lock-session"])
                onActiveFocusChanged: {
                    if (activeFocus) {
                        menu.selected = 0
                    }
                }
            }

            PowerButton {
                icon: "\uf236"
                label: "sleep"
                onActivated: menu.run(["systemctl", "suspend"])
                onActiveFocusChanged: {
                    if (activeFocus) {
                        menu.selected = 1
                    }
                }
            }

            PowerButton {
                icon: "\uf021"
                label: "reboot"
                onActivated: menu.run(["systemctl", "reboot"])
                onActiveFocusChanged: {
                    if (activeFocus) {
                        menu.selected = 2
                    }
                }
            }

            PowerButton {
                icon: "\uf011"
                label: "power"
                onActivated: menu.run(["systemctl", "poweroff"])
                onActiveFocusChanged: {
                    if (activeFocus) {
                        menu.selected = 3
                    }
                }
            }
        }
    }
}
