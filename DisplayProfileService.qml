pragma Singleton
pragma ComponentBehavior: Bound

import Quickshell
import QtQuick
import qs.Common
import Quickshell.Hyprland

Singleton {
    id: root

    property var profiles: []

    function setProfiles() {
        Proc.runCommand("displayProfile:listProfiles", ["hype", "ipc", "call", "outputs", "listProfiles"], (output, exitCode) => {
            if (exitCode != 0) {
                return;
            }
            const lines = output.trim().split('\n');
            root.profiles = lines.map(line => {
                const match = line.match(/^(\S+)(?:\s+\[([^\]]+)\])?\s+->\s+(.+)$/);
                if (!match) return null;
                const flags = match[2] ? match[2].split(',').map(f => f.trim()) : [];
                return {
                    name: match[1],
                    outputs: JSON.parse(match[3]),
                    active: flags.includes('active'),
                    matched: flags.includes('matched')
                };
            }).filter(p => p !== null);
        });
    }

    Component.onCompleted: {
        setProfiles();
    }

    function applyProfile(profile: var): void {
        Proc.runCommand("displayProfile:setProfile", ["hype", "ipc", "call", "outputs", "setProfile", profile.name], (output, exitCode) => {
            if (exitCode != 0) {
                return;
            }
        });
    }
}