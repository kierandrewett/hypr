import QtQuick

Rectangle {
    id: root

    property int size: 4
    property color dotColor: "white"

    width: size
    height: size
    radius: size / 2
    color: dotColor
}
