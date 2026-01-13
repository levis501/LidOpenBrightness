#!/bin/bash
# Installation script for Lid Open Brightness utility

set -e

echo "Installing Lid Open Brightness utility..."

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "Please run with sudo: sudo ./install.sh"
    exit 1
fi

# Install acpid if not already installed
if ! command -v acpid &> /dev/null; then
    echo "Installing acpid..."
    apt-get update
    apt-get install -y acpid
fi

# Copy the script and handler to /usr/local/bin
echo "Installing scripts to /usr/local/bin..."
cp lid-brightness.py /usr/local/bin/
cp lid-brightness-handler.sh /usr/local/bin/
chmod +x /usr/local/bin/lid-brightness.py
chmod +x /usr/local/bin/lid-brightness-handler.sh

# Install ACPI event handler
echo "Installing ACPI event handler..."
cp lid-brightness-event /etc/acpi/events/

# Restart acpid to load the new event
echo "Restarting acpid..."
systemctl restart acpid

echo ""
echo "Installation complete!"
echo ""
echo "The utility will now run automatically when you open your laptop lid."
echo "You can also run it manually: sudo /usr/local/bin/lid-brightness.py"
echo ""
echo "Logs are written to /var/log/lid-brightness.log"
echo "To test: Close and open your laptop lid."
