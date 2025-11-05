#!/bin/sh

set -e

# Print swap device
echo Swap device is:
swapon --show

# Run background process for verification
echo Running background process ...
sleep infinity &
jobs

# Set hibernation without wakeup sources
echo Setting shutdown as hibernation method ...
echo shutdown > /sys/power/disk

# Enter hibernation
echo Entering hibernation ...
echo disk > /sys/power/state

