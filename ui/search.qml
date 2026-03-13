import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import qs.utils
import qs.widgets

PanelWindow {
    id: root

    // ---------- STATE ----------

    property bool open: false

    readonly property int searchTopMargin:
        Math.round(
            root.screen.height
            * Config.searchTopMarginPercent
            / Screen.devicePixelRatio
        ) * Screen.devicePixelRatio

    visible: true

    // ---------- LAYER SHELL ----------

    WlrLayershell.namespace: "quickshell:search"
    WlrLayershell.layer: WlrLayer.overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
    exclusionMode: ExclusionMode.Ignore
    exclusiveZone: 0
    color: "transparent"

    screen: Quickshell.screens.find(
        s => s.name === Hyprland.focusedMonitor?.name
    ) ?? null

    anchors {
        top: true
        left: true
        right: true
    }

    implicitHeight: searchBackground.implicitHeight + searchTopMargin

    mask: Region {
        item: searchBackground
    }

    // ---------- KEY HANDLING ----------

    Component.onCompleted: {
        open = true
    }

    onOpenChanged: {
        if (open)
            openAnim.restart()
    }

    // ---------- SEARCH BAR ----------

    Rectangle {
        id: searchBackground

        width: Math.min(parent.width - 32, Config.searchMaxWidth)
        implicitHeight: 56
        color: "transparent"

        opacity: 0
        scale: 0.96
        y: searchTopMargin - 8

        anchors {
            top: parent.top
            horizontalCenter: parent.horizontalCenter
            topMargin: searchTopMargin
        }

        // border
        Rectangle {
            anchors.fill: parent
            radius: Config.searchCornerRadius
            color: Config.searchBorderColor
            antialiasing: true
        }

        // background
        Rectangle {
            anchors.fill: parent
            anchors.margins: 1
            radius: Config.searchCornerRadius - 1
            color: Config.searchColor
            antialiasing: true
        }

        SymbolicIcon {
            anchors {
                verticalCenter: parent.verticalCenter
                left: parent.left
                leftMargin: 16
            }

            name: "system-search-symbolic"
            color: Config.fgColor
        }

        TextField {
            id: searchField

            anchors.fill: parent
            leftPadding: 46
            rightPadding: 16

            placeholderText: "Search your apps and files…"
            placeholderTextColor: Qt.rgba(
                Config.fgColor.r,
                Config.fgColor.g,
                Config.fgColor.b,
                0.6
            )

            color: Config.fgColor
            background: null
            focus: root.open
        }
    }

    // ---------- OPEN ANIMATION ----------

    ParallelAnimation {
        id: openAnim

        NumberAnimation {
            target: searchBackground
            property: "opacity"
            from: 0
            to: 1
            duration: 140
            easing.type: Easing.OutCubic
        }

        NumberAnimation {
            target: searchBackground
            property: "y"
            from: searchTopMargin - 8
            to: searchTopMargin
            duration: 180
            easing.type: Easing.OutCubic
        }

        NumberAnimation {
            target: searchBackground
            property: "scale"
            from: 0.96
            to: 1
            duration: 180
            easing.type: Easing.OutCubic
        }
    }
}
