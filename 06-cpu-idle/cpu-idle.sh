#!/bin/sh

set -e

CPUIDLE_GOVERNOR=${CPUIDLE_GOVERNOR:-menu}

#Display available governors
echo Available governors:
cat /sys/devices/system/cpu/cpuidle/available_governors

# Display current governor
echo Current governor:
cat /sys/devices/system/cpu/cpuidle/current_governor

# Set $CPUIDLE_GOVERNOR governor
echo Setting governor \"${CPUIDLE_GOVERNOR}\" ...
echo $CPUIDLE_GOVERNOR > /sys/devices/system/cpu/cpuidle/current_governor
