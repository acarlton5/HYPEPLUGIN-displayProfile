# Display Profile

A [DankMaterialShell](https://github.com/AvengeMedia/DankMaterialShell) plugin for Hyprland that lets you quickly switch between saved display profiles through a keyboard-driven modal.

![Display Profile modal showing Default, Full, Work and Play profiles](screenshot.png)

## Features

- Lists all display profiles defined in your Hyprland config
- Keyboard navigation (arrows, Tab, Vim keys, Enter/Escape)
- Mouse support (click to select, double-click to apply)
- Registers 3 IPC commands:

```
hype ipc call displayProfile toggle
hype ipc call displayProfile open
hype ipc call displayProfile close
```

## Installation

### From Plugin Registry (Recommended)

```bash
hype plugins install displayProfile
# or via the Plugins tab in DMS settings
```

### Manual

```bash
cp -r displayProfile ~/.config/DankMaterialShell/plugins/

# Then enable it in the Plugins tab inside DMS settings
```

## Usage

Bind the toggle command to a key in your `hyprland.conf`:

```ini
bind = $mod, P, exec, hype ipc call displayProfile toggle
```

Or run it directly from a terminal:

```bash
hype ipc call displayProfile open
```

## Requirements

- DankMaterialShell >= 0.6.2
- Hyprland with at least one `monitorv2` profile defined in `hyprland.conf`

## Compatibility

| Compositor | Support |
|-----------|---------|
| Hyprland | ✓ |

Works on any Linux distribution.

## Contributing

Found a bug or want to add a feature? Open an issue or submit a pull request!

## License

MIT — see [LICENCE](LICENCE) for details.
