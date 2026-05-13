import QtQuick
import Quickshell.Io
import qs.Modules.Plugins

PluginComponent {
    id: root

    property var popoutService: null

    DisplayProfileModal {
        id: modal
    }

    IpcHandler {
        function open(): string {
            modal.shouldBeVisible = true;
            modal.openCentered();
            DisplayProfileService.setProfiles();
            return "DISPLAY_SETTINGS_OPEN_SUCCESS";
        }

        function close(): string {
            modal.shouldBeVisible = false;
            modal.close();
            return "DISPLAY_SETTINGS_CLOSE_SUCCESS";
        }

        function toggle(): string {
            if (modal.shouldBeVisible) {
                return close();
            }
            return open();
        }

        target: "displayProfile"
    }
}