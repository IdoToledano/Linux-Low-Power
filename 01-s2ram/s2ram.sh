#!/bin/sh

set -e

# Get current tty device
TTYDEV=$(tty | cut -d'/' -f 3)

# Enable wakeup from TTY event
echo Enabling wakeup from tty device: $(tty) ...
echo enabled > /sys/class/tty/$TTYDEV/power/wakeup

# Run background process for verification
echo Running background process ...
sleep infinity &
jobs

# Set s2ram sleep mode
echo Settings s2ram as sleep method ...
echo deep > /sys/power/mem_sleep

# Enter s2ram
echo Entering s2ram ...
echo mem > /sys/power/state
