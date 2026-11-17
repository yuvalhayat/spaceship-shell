
import Quickshell
import QtQuick

FloatingWindow {
    id: root

    title: "Spaceship Shell - Development Preview"

    implicitWidth: 900
    implicitHeight: 560

    color: "#070D16"

    Rectangle {
        anchors.fill: parent

        color: "#070D16"
        border.color: "#176B91"
        border.width: 1

        Text {
            anchors.centerIn: parent

            text: "SPACESHIP SHELL\nDEVELOPMENT PREVIEW"

            color: "#42C9F2"

            font.family: "monospace"
            font.pixelSize: 14
            font.letterSpacing: 2

            horizontalAlignment: Text.AlignHCenter
        }
    }
}
