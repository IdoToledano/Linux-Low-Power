#!/bin/sh

set -e

CPUFREQ_GOVERNOR=$(CPUFREQ_GOVERNOR:-performance}
CPUFREQ_POLICIES=${CPUFREQ_POLICIES:-CPUFREQ_POLICIES is not set or empty}}
BENCHMARK_COMMAND=${BENCHMARK_COMMAND:?BENCHMARK_COMMAND is not set or empty}

#Set $CPUFREq_GOVERNOR governor to all clusters ...

for i in $CPUFREQ_POLICIES
do
	echo $CPUFREQ_GOVERNOR > /sys/devices/system/cpu/cpufreq/policy{i}/scaling_governor
done

echo Running benchmark \(look at power usage\) ...
time $BENCHMARK_COMMAND
