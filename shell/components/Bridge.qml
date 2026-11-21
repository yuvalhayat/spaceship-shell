import QtQuick

Item {
    id: root

    width: 1100
    height: 700

    Rectangle {
        anchors.fill: parent
        color: "#070D16"

        Row {
            anchors.fill: parent
            anchors.margins: 20
            spacing: 16

            // Left application deck
            Panel {
                width: 280
                height: parent.height
            }

            // Right camera viewport
            Panel {
                width: parent.width - 280 - 16
                height: parent.height

                panelColor: "#0A1926"
            }
        }
    }
}
