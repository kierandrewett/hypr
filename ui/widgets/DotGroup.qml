import QtQuick

Item {
    id: root

    property int count: 0
    property int dotSize: 5
    property int spacing: 3
    property color dotColor: "white"
    // internal state
    property int _lastCount: -1
    property bool animate: true

    width: row.implicitWidth
    height: dotSize

    Row {
        id: row

        anchors.centerIn: parent
        spacing: root.spacing

        Repeater {
            model: root.count

            Rectangle {
                width: root.dotSize
                height: root.dotSize
                radius: width / 2
                color: root.dotColor
                opacity: 1
                scale: 1
                transformOrigin: Item.Center
            }

        }

    }

}
