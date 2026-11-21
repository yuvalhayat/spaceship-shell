
import Quickshell
import QtQuick
import "components"
import "theme"

FloatingWindow {
    id: root

    title: "Spaceship Shell - Development Preview"

    implicitWidth: 1100
    implicitHeight: 700

    Colors {
        id: palette
    }

    color: palette.background

    Bridge {
        anchors.fill: parent
    }
}
