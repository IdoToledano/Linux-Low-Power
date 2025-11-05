#!/bin/sh

set -e

TASK_PID=${TASK_PID:?TASK_PID not set or empty}
SLEEP_TIMEOUT=${SLEEP_TIMEOUT:-10}
SAVECWD=$(pwd)

# Mount cgroup filesystem
mount -t cgroup none /sys/fs/cgroup

# Create cgroup named `foo`
mkdir /sys/fs/cgroup/foo && cd /sys/fs/cgroup/foo

# Restrict group's timeslice to 10ms per 50ms
echo 10000 > cpu.cfs_qutoa_us # quota = 10ms
echo 50000 > cpu.cfs_period_us # period = 50ms

# Add $TASK_PID to foo group
echo $TASK_PID > tasks

echo Sleeping for $SLEEP_TIMEOUT seconds ...
sleep $SLEEP_TIMEOUT

# Remove $TASK_PID from foo cgroup by moving it to the root cgroup
echo $TASK_PID > /sys/fs/cgroup/tasks

cd $SAVECWD
