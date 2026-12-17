pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    readonly property string primaryOutput: settings.primaryOutput
    readonly property string secondaryOutput: settings.secondaryOutput
    readonly property string nodeExporterUrl: settings.nodeExporterUrl
    readonly property string uptimeKumaUrl: settings.uptimeKumaUrl
    readonly property string uptimeKumaSlug: settings.uptimeKumaSlug

    FileView {
        path: `${Quickshell.shellDir}/config.json`
        blockLoading: true

        JsonAdapter {
            id: settings

            property string primaryOutput
            property string secondaryOutput
            property string nodeExporterUrl
            property string uptimeKumaUrl
            property string uptimeKumaSlug
        }
    }
}
