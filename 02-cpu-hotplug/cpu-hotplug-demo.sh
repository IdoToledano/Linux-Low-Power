#!/bin/sh

set -e

CPU_KILL_LIST=${CPU_KILL_LIST:?CPU_KILL_LIST is not set or empty}
SLEEP_TIMEOUT=${SLEEP_TIMEOUT:-10}

# Kill CPUs in $CPU_KILL_LIST
for i in $CPU_KILL_LIST
do
	echo Killing CPU $i ...
	echo 0 > /sys/devices/system/cpu/cpu${i}/online
done

# Wait for show effect
echo Sleeping for $SLEEP_TIMEOUT seconds \(look at power usage\)
sleep $SLEEP_TIMEOUT

# Boot CPUs in $CPU_KILL_LIST
for i in $CPU_KILL_LIST
do
	echo Booting CPU $i ...
	echo 1 > /sys/devices/system/cpu/cpu${i}/online
done


