#!/bin/sh

set -e

SLEEP_TIMEOUT=${SLEEP_TIMEOUT:-10}
GPU_CORE0_CLOCK_DELAY_MS=10

# Force device to stay on
echo Setting gpu core0 clock control to on ...
echo on > /sys/devices/platform/gpu_core0_clk/power/control

# Wait for show effect
echo Sleeping for $SLEEP_TIMEOUT seconds \(look at power source\) ...
sleep $SLEEP_TIMEOUT

# Set device control to auto
echo Setting gpu core0 clock control to auto
echo auto > /sys/devices/platform/gpu_core0_clk/power/control

# Set delay of $GPU_CORE0_CLOCK_DELAY_MS, after which the device should enter low-power mode
echo Changing device delay to $GPU_CORE0_CLOCK_DELAY_MS ...
echo $GPU_CORE0_CLOCK_DELAY_MS > /sys/devices/platform/gpu_core0_clk/power/autosuspend_delay_ms

