pragma Singleton

import QtQuick

QtObject {
    //general
    readonly property color background: "#000000"
    readonly property color backgroundHover: "#000020" //need to change

    readonly property color panelOutline: "#639bff"

    readonly property color textColor:"#cbdbfc"
    readonly property color textColorHover:"#cbdbfc" //need to change


    /*
    TODO:
    remove unnecessary colors
    change:
    backgroundHover
    panelOutline

    toggleButtonTextOn
    toggleButtonTextOnHover
    toggleButtonBackgroundOnHover

    scrollablePaneContentBackground
    scrollablePaneContentHover

    mainPanelBottomText
    */

    //------- buttons ---------
    //toggleable button
    readonly property color toggleButtonOutline: "#cbdbfc"

    readonly property color toggleButtonTextOn: "#cbdbfc" //based on refrence images activated buttons should have diff colors in their text,need to change
    readonly property color toggleButtonTextOnHover: "#cbdbfc" //based on refrence images activated buttons should have diff colors their text,need to change

    readonly property color toggleButtonBackgroundOn: "#5fcde4"    
    readonly property color toggleButtonBackgroundOnHover: "#5fcde4" //need to change

    //stateless button
    readonly property color statelessButtonOutline: "#847e87"

    readonly property color statelessButtonText: textColor
    readonly property color statelessButtonTextHover: textColorHover

    //arrows
    readonly property color arrow: "#cbdbfc" //keep it a seperate property
    readonly property color arrowHover: "#cbdbfc" //keep it a seperate property


    //------- Menu bar ---------
    readonly property color menuBarBackground: background   //keep it a seperate property
    readonly property color menuBarOutline: "#cbdbfc"       //keep it a seperate property
    readonly property color menuBarCentralText: textColor   //keep it a seperate property

    //------- task bar ---------
    readonly property color taskBarBackground: background   //keep it a seperate property
    readonly property color taskBarOutline: "#cbdbfc"       //keep it a seperate property

    readonly property color taskBarClock : "#cbdbfc"        //keep it a seperate property
    readonly property color taskBarDate: "#cbdbfc"          //keep it a seperate property

    readonly property color taskBarFuelPercentage: "#cbdbfc"//keep it a seperate property
    readonly property color taskBarFuelText: textColor
    readonly property color taskBarFuelEmpty: "#306082"     //keep it a seperate property
    readonly property color taskBarFuelFull: "#5fcde4"      //keep it a seperate property

    //------clock pane-------
    readonly property color clock: "#cbdbfc"                //keep it a seperate property
    readonly property color date: "#cbdbfc"                 //keep it a seperate property

    //------scrollable pane-------
    readonly property color scrollablePaneContentBackground: "#000000" //keep it a seperate property //need to change
    readonly property color scrollablePaneContentHover: "#000000"      //keep it a seperate property //need to change

    readonly property color scrollablePaneSliderColor: "#5fcde4"

    //main pannel
    readonly property color mainPanelTopText: "#cbdbfc"     //keep it a seperate property
    readonly property color mainPanelBottomText: "#cbdbfc"  //keep it a seperate property //need to change
}
