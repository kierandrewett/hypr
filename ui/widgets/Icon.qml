import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Widgets
import org.kde.kirigami as Kirigami

Item {
    id: root

    property string name: ""
    property int size: 16
    property bool ignoreMissing: false

    implicitWidth: size
    implicitHeight: size
    width: size
    height: size

    Rectangle {
        anchors.fill: parent
        color: "transparent"

        Image {
            id: img

            anchors.fill: parent
            width: parent.width
            height: parent.height
            fillMode: Image.PreserveAspectFit
            source: Quickshell.iconPath(root.name, root.ignoreMissing)
            antialiasing: true
            asynchronous: true
            mipmap: true
            smooth: true
        }

    }

}
