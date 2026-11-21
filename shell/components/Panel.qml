
import QtQuick
import "../theme"

Rectangle {
    id: root

    // Our centralized palette
    Colors {
        id: palette
    }

    // Configurable appearance
    property color panelColor: palette.panel
    property color outlineColor: palette.outline
    property int outlineWidth: 1
    property real cornerRadius: 0

    // Default appearance
    color: panelColor

    border.color: outlineColor
    border.width: outlineWidth

    radius: cornerRadius
}
