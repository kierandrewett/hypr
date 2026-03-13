import QtQuick
import qs.utils
import qs.widgets

DockButton {
    id: root

    property var entry: null
    readonly property bool hasEntry: entry !== null
    readonly property string appId: hasEntry ? entry.appId : ""
    readonly property int instanceCount: hasEntry ? entry.instanceCount : 0
    readonly property bool pinned: hasEntry ? entry.pinned : false
    property int iconSize: Math.round((Config.dockSize * Config.dockIconSizePercent) / 8) * 8

    hitExtension: Config.dockOuterGap + (Config.dockPadding * 2)
    size: Config.dockSize
    enabled: hasEntry
    Component.onCompleted: {
        console.log("DockAppLauncher:", appId, pinned);
    }
    onClicked: {
        if (!hasEntry)
            return ;

        if (instanceCount > 0 && entry.primaryToplevel)
            entry.primaryToplevel.activate();
        else
            Apps.launchApp(appId);
    }

    Icon {
        name: hasEntry ? Apps.findAppIcon(appId) : ""
        size: root.iconSize
        visible: hasEntry
    }

    overlay: DotGroup {
        visible: hasEntry && instanceCount > 0
        count: instanceCount
        animate: hasEntry && entry.instanceCountChanged
        dotSize: Config.dockSize / 14
        spacing: Config.dockSize / 20
        dotColor: Config.fgColor

        anchors {
            horizontalCenter: parent.horizontalCenter
            bottom: parent.bottom
            bottomMargin: Config.dockSize / 40
        }

    }

}
