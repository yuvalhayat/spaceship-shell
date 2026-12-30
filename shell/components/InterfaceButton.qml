import QtQuick
import "../theme"

/*
TODO:
maybe make "active" only a readable property that can be changed only by api function
*/

Item {
    id: root

    enum ButtonType{
        Stateless, //could be arrow as well
        Toggle
    }

    enum BorderType{
        None,
        Full,
        TopOpen,
        BottomOpen
    }


    property int borderWidth: 2
    /*
    the string that appear in the button
    if the button is of type navigation,the string appear on top of the arrow
    */
    property string labelTop: ""
    property string labelBottom: ""

    //will get value from ButtonType
    property int type : InterfaceButton.ButtonType.Stateless

    //if the button is of type Toggle,the value will be true when the button is active and false otherwise
    property bool active : false

    //define the type of border
    property int borderStyle : InterfaceButton.BorderType.None

    property color topTextColor : Colors.textColor
    property color topTextHoverColor : Colors.textColorHover

    //relevant if we want it to be arrow and have a diffrent color
    property color bottomTextColor : Colors.textColor
    property color bottomTextHoverColor : Colors.textColorHover



    //border
    Outline{
        id: outline
        anchors.fill: root

        color: root.type=== InterfaceButton.ButtonType.Toggle ? Colors.toggleButtonOutline : Colors.statelessButtonOutline
        outlineWidth: root.borderWidth


        topEnabled: root.borderStyle === InterfaceButton.BorderType.BottomOpen || root.borderStyle === InterfaceButton.BorderType.Full
        bottomEnabled: root.borderStyle === InterfaceButton.BorderType.TopOpen || root.borderStyle === InterfaceButton.BorderType.Full

        rightEnabled: root.borderStyle !== InterfaceButton.BorderType.None
        leftEnabled: root.borderStyle !== InterfaceButton.BorderType.None
    }



    //background
    Rectangle {
        id: background

        x: outline.contentRect.x
        y: outline.contentRect.y
        width: outline.contentRect.width
        height: outline.contentRect.height


        color:{
            if(root.type === InterfaceButton.ButtonType.Toggle && root.active)
                return hoverArea.containsMouse ? Colors.toggleButtonBackgroundOnHover : Colors.toggleButtonBackgroundOn
            else
                return hoverArea.containsMouse ? Colors.backgroundHover : Colors.background
        }

        Column{
            anchors.centerIn: parent


            Text {
                id: topText

                text: root.labelTop
                anchors.horizontalCenter: parent.horizontalCenter

                color: {
                    if(root.type === InterfaceButton.ButtonType.Toggle && root.active){
                        return hoverArea.containsMouse ? Colors.toggleButtonTextOnHover : Colors.toggleButtonTextOn
                    }
                    else
                        return hoverArea.containsMouse ? root.topTextHoverColor : root.topTextColor

                }
            }

            Text {
                id: bottomText

                visible: root.labelBottom.length !== 0

                text: root.labelBottom
                anchors.horizontalCenter: parent.horizontalCenter

                color: {
                    if(root.type === InterfaceButton.ButtonType.Toggle && root.active){
                        return hoverArea.containsMouse ? Colors.toggleButtonTextOnHover : Colors.toggleButtonTextOn
                    }
                    else
                        return hoverArea.containsMouse ? root.bottomTextHoverColor : root.bottomTextColor


                }

            }
        }
    }


    signal clicked()

    MouseArea {
        id: hoverArea
        hoverEnabled: true //we might want to make this value dependent on some config file in the future
        anchors.fill: background

        onClicked: root.clicked()
    }
}
