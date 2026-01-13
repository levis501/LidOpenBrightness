#!/bin/bash
# Handler script for lid events - only runs brightness script when lid is opened

# Check if lid is open
LID_STATE=$(cat /proc/acpi/button/lid/*/state 2>/dev/null | awk '{print $2}')

if [ "$LID_STATE" = "open" ]; then
    # Run the brightness script
    /usr/local/bin/lid-brightness.py >> /var/log/lid-brightness.log 2>&1
fi
