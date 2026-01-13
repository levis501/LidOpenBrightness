#!/usr/bin/env python3
"""
Lid Open Brightness - Automatically adjust screen brightness when lid is opened
"""
import os
import sys
import glob


def get_backlight_device():
    """Find the backlight device path"""
    backlight_devices = glob.glob("/sys/class/backlight/*")
    if not backlight_devices:
        return None
    return backlight_devices[0]


def get_brightness(device_path):
    """Get current brightness value"""
    try:
        with open(f"{device_path}/brightness", "r") as f:
            current = int(f.read().strip())
        with open(f"{device_path}/max_brightness", "r") as f:
            maximum = int(f.read().strip())
        return current, maximum
    except (FileNotFoundError, PermissionError, ValueError):
        return None, None


def set_brightness(device_path, value):
    """Set brightness to a specific value"""
    try:
        with open(f"{device_path}/brightness", "w") as f:
            f.write(str(value))
        return True
    except (FileNotFoundError, PermissionError):
        return False


def main():
    # Find backlight device
    device = get_backlight_device()
    if not device:
        print("Error: No backlight device found", file=sys.stderr)
        sys.exit(1)

    # Get current brightness
    current, maximum = get_brightness(device)
    
    if current is None or maximum is None:
        # Unreadable, set to 75%
        print("Warning: Unable to read current brightness")
        target = int(maximum * 0.75) if maximum else 0
        if target > 0 and set_brightness(device, target):
            print(f"Set brightness to 75% ({target}/{maximum})")
        else:
            print("Error: Unable to set brightness", file=sys.stderr)
            sys.exit(1)
        return

    # Calculate percentage
    percentage = (current / maximum) * 100
    print(f"Current brightness: {current}/{maximum} ({percentage:.1f}%)")

    # Check if below 25%
    if percentage < 25:
        target = int(maximum * 0.25)
        if set_brightness(device, target):
            print(f"Brightness was below 25%, set to {target}/{maximum} (25%)")
        else:
            print("Error: Unable to set brightness (check permissions)", file=sys.stderr)
            sys.exit(1)
    else:
        print("Brightness is acceptable, no change needed")


if __name__ == "__main__":
    main()
