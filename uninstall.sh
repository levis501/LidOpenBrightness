#!/bin/bash
# Uninstallation script for Lid Open Brightness utility

set -e

echo "Uninstalling Lid Open Brightness utility..."

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "Please run with sudo: sudo ./uninstall.sh"
    exit 1
fi

# Remove ACPI event handler
echo "Removing ACPI event handler..."
rm -f /etc/acpi/events/lid-brightness-event

# Remove scripts
echo "Removing scripts..."
rm -f /usr/local/bin/lid-brightness.py
rm -f /usr/local/bin/lid-brightness-handler.sh

# Restart acpid
echo "Restarting acpid..."
systemctl restart acpid 2>/dev/null || true

echo ""
echo "Uninstallation complete!"
