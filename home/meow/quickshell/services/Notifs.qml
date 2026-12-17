pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.Notifications

Singleton {
    id: root

    property list<Notification> popups
    property bool centerOpen: false
    readonly property list<Notification> history: [...server.trackedNotifications.values].reverse()

    function dropPopup(n: Notification): void {
        popups = popups.filter(p => p !== n);
    }

    function activate(n: Notification): void {
        const action = n.actions.find(a => a.identifier === "default");
        if (action)
            action.invoke();
        else
            n.dismiss();
    }

    function clear(): void {
        for (const n of [...server.trackedNotifications.values])
            n.dismiss();
        popups = [];
    }

    NotificationServer {
        id: server

        actionsSupported: true
        bodySupported: true
        bodyMarkupSupported: true
        imageSupported: true
        persistenceSupported: true

        onNotification: n => {
            n.tracked = true;
            n.closed.connect(() => root.dropPopup(n));
            root.popups = [n, ...root.popups];
        }
    }
}
