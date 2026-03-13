import QtQuick

Item {
    id: root

    // mode
    property bool square: false
    property int fixedSize: 0
    // layout
    property int paddingX: 16
    property int paddingY: 8
    property int marginX: 3
    property int marginY: 3
    // visuals
    property int radius: 10
    property color hoverColor: Qt.rgba(1, 1, 1, 0.12)
    property color pressedColor: Qt.rgba(1, 1, 1, 0.2)
    property bool hovered: false
    property bool pressed: false
    default property alias content: contentItem.data

    signal clicked()

    implicitWidth: square ? fixedSize : contentItem.implicitWidth + (paddingX + marginX) * 2
    implicitHeight: square ? fixedSize : (parent ? parent.height : contentItem.implicitHeight + (paddingY + marginY) * 2)
    width: implicitWidth
    height: implicitHeight

    Rectangle {
        radius: root.radius
        color: root.pressed ? pressedColor : root.hovered ? hoverColor : "transparent"

        anchors {
            fill: parent
            margins: marginX
        }

        Behavior on color {
            ColorAnimation {
                duration: 100
                easing.type: Easing.OutCubic
            }

        }

    }

    Item {
        id: contentItem

        implicitWidth: childrenRect.width
        implicitHeight: childrenRect.height
        anchors.centerIn: parent
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        onEntered: root.hovered = true
        onExited: root.hovered = false
        onPressed: root.pressed = true
        onReleased: root.pressed = false
        onCanceled: root.pressed = false
        onClicked: root.clicked()
    }

}
