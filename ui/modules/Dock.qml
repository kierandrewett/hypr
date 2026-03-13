import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import qs.utils
import qs.widgets

PanelWindow {
    id: root

    property int dockIconSize: Math.round((Config.dockSize * Config.dockIconSizePercent) / 8) * 8
    readonly property var pinnedApps: Tasks.apps.filter((a) => {
        return a.pinned;
    })
    readonly property var taskApps: Tasks.apps.filter((a) => {
        return !a.pinned;
    })

    function shouldShowSeparator(index) {
        const entry = Tasks.apps[index];
        if (!entry || entry.pinned)
            return false;

        for (let i = 0; i < index; i++) {
            if (Tasks.apps[i].pinned)
                return true;

        }
        return false;
    }

    WlrLayershell.namespace: "quickshell:dock"
    WlrLayershell.layer: WlrLayer.Top
    implicitHeight: Config.dockSize + Config.dockOuterGap + (Config.dockPadding * 2)
    exclusiveZone: Config.dockSize + Config.dockOuterGap + (Config.dockPadding * 2)
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    anchors {
        bottom: true
        left: true
        right: true
    }

    Item {
        id: dockRoot

        width: Config.dockFitToIcons ? dockRow.implicitWidth : parent.width - (2 * Config.dockOuterGap)
        implicitHeight: dockRow.implicitHeight

        anchors {
            horizontalCenter: Config.dockAlignment === "center" ? parent.horizontalCenter : undefined
            left: Config.dockAlignment === "left" ? parent.left : undefined
            right: Config.dockAlignment === "right" ? parent.right : undefined
            bottom: parent.bottom
            bottomMargin: Config.dockOuterGap
        }

        Rectangle {
            anchors.fill: parent
            radius: Config.dockCornerRadius
            color: Config.dockColor
            border.color: Qt.rgba(0.56, 0.56, 0.56, 0.15)
            border.width: 1
        }

        Row {
            id: dockRow

            spacing: 0
            anchors.left: Config.dockAlignment === "left" ? dockRoot.left : undefined
            anchors.leftMargin: Config.dockAlignment === "left" ? Config.dockPadding : 0
            anchors.right: Config.dockAlignment === "right" ? dockRoot.right : undefined
            anchors.rightMargin: Config.dockAlignment === "right" ? Config.dockPadding : 0
            topPadding: Config.dockPadding
            bottomPadding: Config.dockPadding
            leftPadding: Config.dockPadding
            rightPadding: Config.dockPadding

            Repeater {
                model: Config.dockLayout

                Loader {
                    sourceComponent: {
                        switch (modelData) {
                        case "pinned":
                            return pinnedSection;
                        case "tasks":
                            return tasksSection;
                        case "app_menu":
                            return appMenuSection;
                        case "separator":
                            return separatorSection;
                        default:
                            return null;
                        }
                    }
                }

            }

        }

        Component {
            id: pinnedSection

            Row {
                spacing: 0

                Repeater {
                    model: Tasks.apps

                    DockAppLauncher {
                        entry: modelData
                        visible: modelData && modelData.pinned
                    }

                }

            }

        }

        Component {
            id: tasksSection

            Row {
                spacing: 0

                Repeater {
                    model: Tasks.apps

                    DockAppLauncher {
                        entry: modelData
                        visible: modelData && !modelData.pinned
                    }

                }

            }

        }

        Component {
            id: separatorSection

            Item {
                width: 18
                height: Config.dockSize

                Rectangle {
                    anchors.centerIn: parent
                    width: 1
                    height: parent.height * 0.6
                    color: Qt.rgba(1, 1, 1, 0.25)
                }

            }

        }

        Component {
            id: appMenuSection

            DockButton {
                size: Config.dockSize

                SymbolicIcon {
                    name: Config.dockAppMenuIcon
                    size: root.dockIconSize
                    color: Config.fgColor
                }

            }

        }

    }

}
