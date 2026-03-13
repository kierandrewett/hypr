import QtQuick
import Quickshell
import qs.utils

Item {
    id: root

    property int size: 48
    property int hitExtension: 16
    property double marginX: 0
    property double marginY: 0
    property int radius: Config.dockCornerRadius * (Config.dockIconSizePercent / 0.85)
    property color hoverColor: Qt.rgba(1, 1, 1, 0.12)
    property color pressedColor: Qt.rgba(1, 1, 1, 0.2)

    property bool hovered: false
    property bool pressed: false

    /* tooltip API */
    property string tooltipText: "bingus"
    property bool tooltipEnabled: tooltipText.length > 0

    default property alias content: iconWrap.data
    property alias overlay: overlayWrap.data

    signal clicked()

    implicitWidth: size * 0.9
    implicitHeight: size
    width: size * 0.9
    height: size

    Rectangle {
        id: bg

        anchors.fill: parent
        anchors.topMargin: marginY
        anchors.bottomMargin: marginY
        anchors.leftMargin: marginX
        anchors.rightMargin: marginX
        radius: root.radius
        color: root.pressed
            ? pressedColor
            : root.hovered
                ? hoverColor
                : "transparent"

        Behavior on color {
            ColorAnimation {
                duration: 100
                easing.type: Easing.OutCubic
            }
        }
    }

    Item {
        id: visualLayer
        anchors.fill: bg

        Item {
            id: iconWrap
            implicitWidth: childrenRect.width
            implicitHeight: childrenRect.height
            anchors.centerIn: parent
            scale: root.pressed ? 0.94 : root.hovered ? 1.08 : 1

            Behavior on scale {
                NumberAnimation {
                    duration: 90
                    easing.type: Easing.OutCubic
                }
            }
        }

        Item {
            id: overlayWrap
            anchors.fill: parent
            implicitWidth: 0
            implicitHeight: 0
        }
    }

    MouseArea {
        id: mouse

        width: parent.width
        height: parent.height + root.hitExtension
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton

        onEntered: {
            root.hovered = true

            if (!root.tooltipEnabled)
                return

            // TooltipManager.showTooltipForItem(root, root.tooltipText)
        }

        onExited: {
            root.hovered = false
            // TooltipManager.hideTooltip()
        }

        onPressed: root.pressed = true
        onReleased: root.pressed = false
        onCanceled: root.pressed = false
        onClicked: root.clicked()
    }
}
