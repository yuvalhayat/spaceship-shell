import QtQuick

Item {
    id: root
    //outline color
    property color color
    //outline thickness
    property int outlineWidth : 2

    //will allow to the top/bottom/left/right outline to be displayed
    property bool topEnabled
    property bool bottomEnabled
    property bool leftEnabled
    property bool rightEnabled

    //the rectangle where the content will be put
    property rect contentRect : {

        let x = leftEnabled ? outlineWidth : 0
        let y = topEnabled ? outlineWidth : 0

        return Qt.rect(
        x,
        y,
        root.width - x - (rightEnabled ? outlineWidth : 0),
        root.height - y - (bottomEnabled ? outlineWidth : 0)
        )
    }



    //top outline
    Rectangle {
        id:topOutline
        height: root.outlineWidth
        width: root.width

        anchors.top: parent.top

        color:  root.color
        visible: topEnabled
    }


    //bottom outline
    Rectangle {
        id:bottomOutline
        height: root.outlineWidth
        width: root.width

        anchors.bottom: parent.bottom

        color:  root.color
        visible: bottomEnabled
    }

    //left outline
    Rectangle {
        id:leftOutline
        width: root.outlineWidth

        anchors.left: parent.left

        anchors.top : topEnabled ? topOutline.bottom : root.top
        anchors.bottom : bottomEnabled ? bottomOutline.top : root.bottom

        color:  root.color
        visible: leftEnabled
    }

    //right outline
    Rectangle {
        id:rightOutline
        width: root.outlineWidth

        anchors.right: parent.right
        anchors.top : leftOutline.top
        anchors.bottom : leftOutline.bottom

        color:  root.color
        visible: rightEnabled
    }
}
