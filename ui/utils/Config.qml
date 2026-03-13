import QtQuick
import Quickshell
pragma Singleton

PersistentProperties {
    property int barHeight: 34
    property int cornerSize: 18
    property int barPadding: 3
    property color barColor: '#b5000000'
    property color fgColor: '#ffffff'
    property url wallpaper: "file:///home/kieran/Documents/wallpaper_light.jpg"
    property string primaryScreen: 'DP-1'
    property int dockSize: 84
    property int dockCornerRadius: 20
    property int dockOuterGap: 6
    property double dockIconSizePercent: 0.7
    property int dockPadding: 4
    property var dockPinnedApps: ["org.gnome.Nautilus", "org.mozilla.FirefoxNightly", "discord-canary", "spotify", "code", "org.gnome.Ptyxis", "steam", "obsidian", "datagrip", "io.github.kolunmi.Bazaar", "org.gnome.SystemMonitor", "org.gnome.TextEditor", "pikvm-desktop", "org.gnome.Settings"]
    property color dockColor: '#b5000000'
    property color dockFgColor: '#ffffff'
    property bool dockFitToIcons: true
    property string dockAlignment: "center" // left, center, right
    property var dockLayout: ["app_menu", "pinned", "separator", "tasks"]
    property string dockAppMenuIcon: "fedora-logo-icon"
    property double searchTopMarginPercent: 0.15
    property int searchCornerRadius: 20
    property color searchColor: '#ea000000'
    property color searchBorderColor: '#5c818181'
    property int searchMaxWidth: 650

    reloadableId: "persistedStates"
}
