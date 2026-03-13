import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import qs.utils
import qs.widgets

PanelWindow {
    WlrLayershell.namespace: "quickshell:bar"
    WlrLayershell.layer: WlrLayer.Top
    // Total visual height = bar + curve
    implicitHeight: Config.barHeight + Config.cornerSize
    // Only reserve space for the flat bar
    exclusionMode: ExclusionMode.Ignore
    exclusiveZone: Config.barHeight
    color: "transparent"

    anchors {
        top: true
        left: true
        right: true
    }

    // Bar background
    Rectangle {
        id: bar

        height: Config.barHeight
        color: Config.barColor

        anchors {
            top: parent.top
            left: parent.left
            right: parent.right
        }

    }

    SystemClock {
        id: clock

        precision: SystemClock.Seconds
    }

    Item {
        anchors.fill: bar

        Item {
            width: parent.width
            height: parent.height

            // Left zone
            Item {
                id: leftZone

                width: parent.width / 3

                anchors {
                    left: parent.left
                    top: parent.top
                    bottom: parent.bottom
                }

                BarButton {
                    paddingX: 14

                    anchors {
                        left: parent.left
                        verticalCenter: parent.verticalCenter
                    }

                    Text {
                        // circle unicode char
                        text: "\u25CF"
                        color: Config.fgColor
                        font.weight: Font.DemiBold
                        font.family: "Cantarell"
                        font.pointSize: 18
                    }

                }

            }

            // Center zone
            Item {
                id: centerZone

                width: parent.width / 3

                anchors {
                    horizontalCenter: parent.horizontalCenter
                    top: parent.top
                    bottom: parent.bottom
                }

                BarButton {
                    anchors.centerIn: parent

                    Text {
                        text: Qt.formatDateTime(clock.date, "dd MMM hh:mm:ss")
                        color: Config.fgColor
                        font.weight: Font.DemiBold
                        font.family: "Cantarell"
                        font.pointSize: 11
                    }

                }

            }

            // Right zone
            Item {
                id: rightZone

                width: parent.width / 3

                anchors {
                    right: parent.right
                    top: parent.top
                    bottom: parent.bottom
                }

                BarButton {
                    square: false

                    anchors {
                        right: parent.right
                        verticalCenter: parent.verticalCenter
                    }

                    Row {
                        spacing: 12

                        SymbolicIcon {
                            name: "network-wired-symbolic"
                            color: Config.fgColor
                        }

                        SymbolicIcon {
                            name: "audio-volume-high-symbolic"
                            size: 16
                            color: Config.fgColor
                        }

                        SymbolicIcon {
                            name: "system-shutdown-symbolic"
                            size: 16
                            color: Config.fgColor
                        }

                    }

                }

            }

        }

    }

    // Bar rounded corners
    Item {
        height: Config.cornerSize

        anchors {
            top: bar.bottom
            left: parent.left
            right: parent.right
        }

        RoundCorner {
            corner: RoundCorner.CornerEnum.TopLeft
            implicitSize: Config.cornerSize
            color: Config.barColor

            anchors {
                left: parent.left
                bottom: parent.bottom
            }

        }

        RoundCorner {
            corner: RoundCorner.CornerEnum.TopRight
            implicitSize: Config.cornerSize
            color: Config.barColor

            anchors {
                right: parent.right
                bottom: parent.bottom
            }

        }

    }

}
