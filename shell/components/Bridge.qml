import QtQuick
import "../components"
import "../theme"

Item {
    id: root

    //width: 1920
    //height: 1080


    Rectangle {

        anchors.top: parent.top
        anchors.right: parent.right
        anchors.left: parent.left
        anchors.bottom: parent.bottom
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



                InterfaceButton{
                    id: button1
                    anchors.top: parent.top
                    anchors.horizontalCenter: parent.horizontalCenter

                    width: 80
                    height: 60
                    labelTop: "test"

                    //will get value from ButtonType
                    type : InterfaceButton.ButtonType.Toggle


                    //define the type of border
                    borderStyle : InterfaceButton.BorderType.TopOpen

                    topTextColor : Colors.textColor
                    topTextHoverColor : "#0E4913"

                    //relevant if we want it to be arrow and have a diffrent color
                    bottomTextColor : "#523721"
                    bottomTextHoverColor : "#72A7B0"


                    onClicked:{
                        button1.active = (!button1.active)
                    }
                }

                InterfaceButton{
                    id: button2
                    anchors.centerIn: parent
                    width: 80
                    height: 60
                    labelTop: "test"
                    labelBottom: "niced"

                    //will get value from ButtonType
                    type : InterfaceButton.ButtonType.Stateless


                    //define the type of border
                    borderStyle : InterfaceButton.BorderType.Full

                    topTextColor : Colors.textColor
                    topTextHoverColor : "#0E4913"

                    //relevant if we want it to be arrow and have a diffrent color
                    bottomTextColor : "#523721"
                    bottomTextHoverColor : "#72A7B0"


                    onClicked:{
                        console.log("clicked")
                    }
                }
            }
        }
    }
}
