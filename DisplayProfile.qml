import QtQuick
import qs.Common
import qs.Widgets
import qs.Modules.Plugins

PluginSettings {
    id: root
    pluginId: "displayProfile"

    StyledText {
        anchors.verticalCenter: parent.verticalCenter
        text: "Open, close or toggle the profile picker from a terminal or keybind:\n\nhype ipc call displayProfile toggle\nhype ipc call displayProfile open\nhype ipc call displayProfile close"
        font.pixelSize: Theme.fontSizeMedium
        color: Theme.primary
        width: parent.width
        wrapMode: Text.WordWrap
    }
}