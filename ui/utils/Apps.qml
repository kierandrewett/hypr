import Quickshell
pragma Singleton

Singleton {
    id: root

    function getAllApps() {
        return DesktopEntries.applications;
    }

    function getAppById(appId) {
        return DesktopEntries.byId(appId);
    }

    function getAppByName(appName) {
        const apps = DesktopEntries.applications;
        for (let i = 0; i < apps.values.length; i++) {
            if (apps.values[i] && apps.values[i].name.toLowerCase() === appName.toLowerCase())
                return apps.values[i];
        }
        return null;
    }

    function findAppIcon(appId, appName = null) {
        appId = appId.replace(/\.desktop$/, '');

        let appIcon = null;
        const entry = root.getAppById(appId);
        if (entry && entry.icon)
            appIcon = entry.icon;

        appIcon = root.getAppById(appId)?.icon

        if (!appIcon) {
            let icon = root.getAppByName(appId)?.icon;
            if (icon && icon.length > 0) appIcon = icon;
        }

        if (!appIcon && appName) {
            let icon = root.getAppByName(appName)?.icon;
            if (icon && icon.length > 0) appIcon = icon;
        }

        if (!appIcon)
            appIcon = "application-x-executable";

        return appIcon;
    }

    function launchApp(appId) {
        const entry = root.getAppById(appId);
        if (!entry) {
            console.log("(!!!) Cannot launch app, no such app with ID:", appId);
            return ;
        }

        console.log("(III) Launching app:", entry.name, "(", appId, ")");
        entry.execute();
    }

}
