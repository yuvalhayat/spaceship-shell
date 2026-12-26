
import QtQuick
import "../theme"


Rectangle {
    id: root

    // Configurable appearance
    property color panelColor: Colors.background
    property color outlineColor: Colors.panelOutline
    property int outlineWidth: 1
    property real cornerRadius: 0

    // Default appearance
    color: panelColor

    border.color: outlineColor
    border.width: outlineWidth

    radius: cornerRadius
}
