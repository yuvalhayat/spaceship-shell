
import Quickshell
import QtQuick
import "components"
import "theme"


FloatingWindow {
    id: root

    title: "Spaceship Shell - Development Preview"

    implicitWidth: 1920
    implicitHeight: 1080

    InterfaceMenu{
        id: menu
        mainText: "MAIN SYSTEM MENU"
        leftDesktopName: "RESOURCES"
        rightDesktopName: " MISSON\nCONTROL"

        button4Visible: true
        button4Active: true
        button4Type: InterfaceButton.ButtonType.Toggle
        button4LabelTop: "ONBOARD"
        button4LabelBottom: "CAMERAS"


        button5Visible: true
        button5Type: InterfaceButton.ButtonType.Toggle
        button5LabelTop: "TERMINAL"


        button6Visible: true
        button6Type: InterfaceButton.ButtonType.Toggle
        button6LabelTop: "FILE SYSTEM"


        onButton4Clicked: {
            button4Active = true
            button5Active = false
            button6Active = false
        }

        onButton5Clicked: {
            button4Active = false
            button5Active = true
            button6Active = false
        }

        onButton6Clicked: {
            button4Active = false
            button5Active =  false
            button6Active = true
        }
    }

    color: Colors.background

    Bridge {
        anchors.top: menu.bottom
        anchors.right: parent.right
        anchors.left: parent.left
        anchors.bottom: parent.bottom
    }
}
