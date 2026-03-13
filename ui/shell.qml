//@ pragma RespectSystemStyle
//@ pragma UseQApplication
//@ pragma Env QT_QPA_PLATFORMTHEME=gtk3

import QtQuick
import QtQuick.Controls
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import "modules"
import "utils"
import "widgets"

ShellRoot {
    id: root

    property var initted: false

    Component.onCompleted: {
        if (initted)
            return ;

        console.log("(III) Kobel Shell started");
        console.log("All screens:", Quickshell.screens);
    }

    Variants {
        model: Quickshell.screens

        Wallpaper {
            property var modelData
            readonly property bool isPrimary: modelData.index === root.primaryScreenIndex

            screen: modelData
        }

    }

    Variants {
        model: Quickshell.screens

        Bar {
            property var modelData
            readonly property bool isPrimary: modelData.name === Config.primaryScreen

            visible: isPrimary
            screen: modelData
        }

    }

    Variants {
        model: Quickshell.screens

        Dock {
            property var modelData
            readonly property bool isPrimary: modelData.name === Config.primaryScreen

            visible: isPrimary
            screen: modelData
        }

    }

}
