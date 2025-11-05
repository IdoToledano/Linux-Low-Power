#!/bin/sh

set -e

CPU_KILL_LIST=${CPU_KILL_LIST:?CPU_KILL_LIST is not set or empty}
BENCHMARK_COMMAND=${BENCHMARK_COMMAND:?BENCHMARK_COMMAND is not set or empty}

# Kill CPUs in $CPU_KILL_LIST
for i in $CPU_KILL_LIST
do
	echo Kiling CPU $i ...
	echo 0 > /sys/devices/system/cpu/cpu${i}/online
done

echo Running benchmark \(look at power usage\) ...
time $BENCHMARK_COMMAND

# Boot CPUs in $CPU_KILL_LIST
for i in $CPU_KILL_LIST
do
	echo Booting CPU $i ...
	echo 1 > /sys/devices/system/cpu/cpu${i}/online
done

