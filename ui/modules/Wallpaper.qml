import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.utils

PanelWindow {
    WlrLayershell.namespace: "quickshell:wallpaper"
    WlrLayershell.layer: WlrLayer.Bottom
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    Rectangle {
        anchors.fill: parent
        clip: true
        color: "transparent"

        Image {
            anchors.fill: parent
            source: Config.wallpaper
            fillMode: Image.PreserveAspectCrop
            smooth: true
        }

    }

}
