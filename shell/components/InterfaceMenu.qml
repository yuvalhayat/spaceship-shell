import QtQuick
import "../theme"



/*
TODO later: make the desktops part of a list/array,and rewrite the component to be dependent on the desktop index (?)

*/

/*
    a general menu for each desktop to implement
    always has height of 104 pixels

    will always have the following layout:

    —————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————
    leftDesktopName powerBtn settingsBtn   button1 bttonn2                                 button3   button4 button5 button6 rightDesktopName
    <-----                                                      mainText                                                               ----->
    —————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————————
    the left and right arrow will switch desktop

    powerBtn will open the power menu

    settingsBtn will open the setting menu

    button1-6 are optional and their behavior and funtionality is determined by the current desktop.
    if they dont have funtionality they may no be visable at all

*/
Item {
    id:root

    height: 104
    anchors.top: parent.top
    anchors.left: parent.left
    anchors.right: parent.right

    property string mainText : ""
    property string leftDesktopName : ""
    property string rightDesktopName : ""

    signal leftArrowClicked()
    signal rightArrowClicked()
    signal powerButtonClicked()
    signal settingsButtonClicked()


    //expose properties of button1
    property int button1Type : InterfaceButton.ButtonType.Stateless
    property string button1LabelTop: ""
    property string button1LabelBottom: ""
    property bool button1Active: false
    property bool button1Visible: false
    signal button1Clicked()

    //expose properties of button2
    property int button2Type : InterfaceButton.ButtonType.Stateless
    property string button2LabelTop: ""
    property string button2LabelBottom: ""
    property bool button2Active: false
    property bool button2Visible: false
    signal button2Clicked()

    //expose properties of button3
    property int button3Type : InterfaceButton.ButtonType.Stateless
    property string button3LabelTop: ""
    property string button3LabelBottom: ""
    property bool button3Active: false
    property bool button3Visible: false
    signal button3Clicked()

    //expose properties of button4
    property int button4Type : InterfaceButton.ButtonType.Stateless
    property string button4LabelTop: ""
    property string button4LabelBottom: ""
    property bool button4Active: false
    property bool button4Visible: false
    signal button4Clicked()

    //expose properties of button5
    property int button5Type : InterfaceButton.ButtonType.Stateless
    property string button5LabelTop: ""
    property string button5LabelBottom: ""
    property bool button5Active: false
    property bool button5Visible: false
    signal button5Clicked()


    //expose properties of button6
    property int button6Type : InterfaceButton.ButtonType.Stateless
    property string button6LabelTop: ""
    property string button6LabelBottom: ""
    property bool button6Active: false
    property bool button6Visible: false
    signal button6Clicked()

    Outline {
        id: outline
        anchors.fill: root

        topEnabled : true
        bottomEnabled : true
        leftEnabled : false
        rightEnabled : false

        color: Colors.menuBarOutline
        outlineWidth: 4
    }


    //background
    Rectangle {
        id: background

        x: outline.contentRect.x
        y: outline.contentRect.y
        width: outline.contentRect.width
        height: outline.contentRect.height
        color: Colors.menuBarBackground


        InterfaceButton {
            id: leftArrow

            anchors.top: background.top
            anchors.left: background.left
            anchors.bottom: background.bottom
            width: 96

            borderStyle: InterfaceButton.BorderType.None

            labelTop: leftDesktopName
            labelBottom: "<---"

            bottomTextColor: Colors.arrow
            bottomTextHoverColor: Colors.arrowHover
            onClicked: root.leftArrowClicked()
        }

        InterfaceButton{
            id: powerButton

            anchors.top: background.top
            anchors.left: leftArrow.right
            height: 52
            width: 136

            borderWidth: 4
            borderStyle: InterfaceButton.BorderType.TopOpen

            labelTop: "POWER"
            onClicked:root.powerButtonClicked()

        }

        InterfaceButton{
            id: settingsButton

            anchors.top: background.top
            anchors.left: powerButton.right
            anchors.leftMargin: 16

            height: 52
            width: 136

            borderWidth: 4
            borderStyle: InterfaceButton.BorderType.TopOpen

            labelTop: "CONTROLS"
            onClicked: root.settingsButtonClicked()
        }



        InterfaceButton{
            id: button1

            anchors.top: background.top
            anchors.left: settingsButton.right
            anchors.leftMargin: 64

            height: 52
            width: 136

            borderWidth: 4
            borderStyle: InterfaceButton.BorderType.TopOpen

            type: button1Type
            active: button1Active
            labelTop: button1LabelTop
            labelBottom: button1LabelBottom
            visible: button1Visible
            onClicked: root.button1Clicked()
        }

        InterfaceButton{
            id: button2

            anchors.top: background.top
            anchors.left: button1.right
            anchors.leftMargin: 16

            height: 52
            width: 136

            borderWidth: 4
            borderStyle: InterfaceButton.BorderType.TopOpen

            type: root.button2Type
            active: root.button2Active
            labelTop: root.button2LabelTop
            labelBottom: root.button2LabelBottom
            visible: root.button2Visible
            onClicked: root.button2Clicked()
        }

        InterfaceButton {
            id: rightArrow

            anchors.top: background.top
            anchors.right: background.right
            anchors.bottom: background.bottom
            width: 96

            borderStyle: InterfaceButton.BorderType.None

            labelTop: rightDesktopName
            labelBottom: "--->"

            bottomTextColor: Colors.arrow
            bottomTextHoverColor: Colors.arrowHover
            onClicked:root.rightArrowClicked()
        }

        InterfaceButton{
            id: button6

            anchors.top: background.top
            anchors.right: rightArrow.left

            height: 52
            width: 136

            borderWidth: 4
            borderStyle: InterfaceButton.BorderType.TopOpen

            type: root.button6Type
            active: root.button6Active
            labelTop: root.button6LabelTop
            labelBottom: root.button6LabelBottom
            visible: root.button6Visible
            onClicked: root.button6Clicked()
        }




        InterfaceButton{
            id: button5

            anchors.top: background.top
            anchors.right: button6.left
            anchors.rightMargin: 16

            height: 52
            width: 136

            borderWidth: 4
            borderStyle: InterfaceButton.BorderType.TopOpen
            type: root.button5Type
            active: root.button5Active
            labelTop: root.button5LabelTop
            labelBottom: root.button5LabelBottom
            visible: root.button5Visible
            onClicked: root.button5Clicked()
        }


        InterfaceButton{
            id: button4

            anchors.top: background.top
            anchors.right: button5.left
            anchors.rightMargin: 16

            height: 52
            width: 136

            borderWidth: 4
            borderStyle: InterfaceButton.BorderType.TopOpen
            type: root.button4Type
            active: root.button4Active
            labelTop: root.button4LabelTop
            labelBottom: root.button4LabelBottom
            visible: root.button4Visible
            onClicked: root.button4Clicked()
        }


        InterfaceButton{
            id: button3

            anchors.top: background.top
            anchors.right: button4.left
            anchors.rightMargin: 64

            height: 52
            width: 136

            borderWidth: 4
            borderStyle: InterfaceButton.BorderType.TopOpen

            type: root.button3Type
            active: root.button3Active
            labelTop: root.button3LabelTop
            labelBottom: root.button3LabelBottom
            visible: root.button3Visible
            onClicked: root.button3Clicked()
        }



        Text {
            id: centralText
            text: mainText

            color: Colors.menuBarCentralText

            font.pointSize: 18


            height: 38
            anchors.bottom: background.bottom
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }


}
