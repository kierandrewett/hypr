pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.utils

Singleton {
    id: root

    property var _entries: new Map()
    property list<QtObject> apps: []

    // track global toplevel count so we can detect changes reliably
    property int _lastTopCount: -1

    component TaskEntry: QtObject {
        property string appId
        property bool pinned: false

        // what the dock cares about for dots
        property int instanceCount: 0
        property int previousInstanceCount: 0
        property bool instanceCountChanged: false

        // optional: keep one toplevel to activate on click
        property var primaryToplevel: null
    }

    Component {
        id: entryComp
        TaskEntry {}
    }

    function ensureEntry(appId) {
        const key = appId.toLowerCase()
        if (_entries.has(key))
            return _entries.get(key)

        const e = entryComp.createObject(root, { appId: appId })
        _entries.set(key, e)
        apps.push(e)
        return e
    }

    function rebuild() {
        const pinned = Config.dockPinnedApps ?? []
        const pinnedSet = new Set(pinned.map(a => a.toLowerCase()))

        // snapshot previous counts
        for (const e of _entries.values()) {
            e.previousInstanceCount = e.instanceCount
            e.instanceCount = 0
            e.primaryToplevel = null
            e.pinned = pinnedSet.has(e.appId.toLowerCase())
        }

        // ensure pinned apps exist
        for (const appId of pinned) {
            const e = ensureEntry(appId)
            e.pinned = true
        }

        // count running windows
        for (const t of ToplevelManager.toplevels.values) {
            if (!t.appId) continue
            const e = ensureEntry(t.appId)
            e.instanceCount += 1
            if (!e.primaryToplevel)
                e.primaryToplevel = t
        }

        // detect changes
        for (const e of _entries.values()) {
            e.instanceCountChanged =
                e.instanceCount !== e.previousInstanceCount
        }

        // remove unpinned + not running
        for (const [key, e] of _entries) {
            if (!e.pinned && e.instanceCount === 0) {
                _entries.delete(key)
                const idx = apps.indexOf(e)
                if (idx !== -1) apps.splice(idx, 1)
                e.destroy()
            }
        }
    }

    function maybeRebuild() {
        const c = ToplevelManager.toplevels.values.length
        if (c === _lastTopCount) return
        _lastTopCount = c
        rebuild()
    }

    // cheap extra trigger: focus changes often accompany window lifecycle
    Connections {
        target: ToplevelManager
        function onActiveToplevelChanged() {
            maybeRebuild()
        }
    }

    // fallback: catches any missed notifications
    Timer {
        interval: 250
        running: true
        repeat: true
        onTriggered: maybeRebuild()
    }

    Component.onCompleted: {
        maybeRebuild()
    }
}
