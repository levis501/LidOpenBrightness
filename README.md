# Lid Open Brightness

A Utility that can be installed on Ubuntu 24.04 (X11, Gnome 46) which will be triggered when a laptop lid is opened to do the following:

- Get the current screen brightness
- If value is below 25%, set the brightness to 25%, or 75% if the value is unreadable for some reason, 

## Installation

```bash
sudo ./install.sh
```

## Manual Usage

You can also run the utility manually:

```bash
sudo ./lid-brightness.py
```

## Uninstallation

```bash
sudo ./uninstall.sh
```

## How It Works

- **lid-brightness.py**: Python script that checks and adjusts screen brightness
- **lid-brightness-handler.sh**: Handler script that checks if lid is open before running the brightness script
- **lid-brightness-event**: ACPI event configuration that triggers on lid open/close events
- **install.sh**: Installation script (installs acpid if needed)
- **uninstall.sh**: Uninstallation script

The utility uses ACPI events to detect when the laptop lid is opened and automatically adjusts brightness. Logs are written to `/var/log/lid-brightness.log`.
