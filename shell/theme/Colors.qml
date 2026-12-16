import QtQuick

QtObject {
    //general
    readonly property color background: "#000000"
    readonly property color panelOutline: "#639bff"

    //------- buttons ---------
    // TODO: add hovering colors

    //toggleable button
    readonly property color toggleableButtonOutline: "#cbdbfc"

    readonly property color toggleableButtonTextOff: "#cbdbfc"
    readonly property color toggleableButtonTextOn: "#cbdbfc"

    readonly property color toggleableButtonBackgroundOff: "#000000"
    readonly property color toggleableButtonBackgroundOn: "#5fcde4"

    //stateless button
    readonly property color statelessButtonOutline: "#847e87"
    readonly property color statelessButtonText: "#cbdbfc"
    readonly property color statelessButtonBackground: "#000000"


    //arrows
    readonly property color arrow: "#cbdbfc"
    readonly property color arrowHovering: "#cbdbfc"

    readonly property color arrowText: "#cbdbfc"
    readonly property color arrowTextHovering: "#cbdbfc"

    //------- Menu bar ---------
    readonly property color menuBarBackground: "#000000"
    readonly property color menuBarOutline: "#cbdbfc"
    readonly property color menuBarCentralText: "#cbdbfc"

    //------- task bar ---------
    readonly property color taskBarBackground: "#000000"
    readonly property color taskBarOutline: "#cbdbfc"

    readonly property color taskBarClock : "#cbdbfc"
    readonly property color taskBarDate: "#cbdbfc"

    readonly property color taskBarFuelPercentage: "#cbdbfc"
    readonly property color taskBarFuelText: "#cbdbfc"
    readonly property color taskBarFuelEmpty: "#306082"
    readonly property color taskBarFuelFull: "#5fcde4"

    //------clock pane-------
    readonly property color clock: "#cbdbfc"
    readonly property color date: "#cbdbfc"

    //------scrollable pane-------
    readonly property color scrollablePaneTopOutline: "#639bff"
    readonly property color scrollablePaneTopBackground: "#000000"
    readonly property color scrollablePaneTopText: "#cbdbfc"

    readonly property color scrollablePaneContentBackground: "#000000"
    readonly property color scrollablePaneContentHovering: "#000000"


    readonly property color scrollablePaneSliderWindowOutline: "#639bff"
    readonly property color scrollablePaneSliderWindowBackground: "#000000"

    readonly property color scrollablePaneSliderOutline: "#5fcde4"
    readonly property color scrollablePaneSliderBackground: "#5fcde4"

    //main pannel
    readonly property color MainPannelTopText: "#cbdbfc"
    readonly property color MainPannelBottomText: "#cbdbfc"
}
