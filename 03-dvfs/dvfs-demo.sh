#!/bin/sh

set -e

CPUFREQ_FREQ=${CPUFREQ_FREQ:-1200000}
CPUFREQ_POLICIES=${CPUFREQ_POLICIES:-CPUFREQ_POLICIES is not set or empty}}

# Display available governors for clusters $CPUFREQ_POLICIES
echo Available DVFS governors:
cat /sys/devices/system/cpu/cpufreq/policy0/scaling_available_governors

# Display available frequencies for clusters $CPUFREQ_POLICIES
echo Available frequencies:
cat /sys/devices/system/cpu/cpufreq/policy0/scaling_available_frequencies

echo

# Display current governor for clusters $CPUFREQ_POLICIES
for i in $CPUFREQ_POLICIES
do
	echo -n Current cluster $i DVFS governor:
	cat /sys/devices/system/cpu/cpufreq/policy${i}/scaling_governor
done

# Display current frequency for clusters $CPUFREQ_POLICIES
for i in $CPUFREQ_POLICIES
do
	echo -n Current frequency of cluster $i
	cat /sys/devices/system/cpu/cpufreq/policy${i}/scaling_cur_freq
done

echo

# Set $CPUFREQ_FREQ for clusters $CPUFREQ_POLICIES
for i in $CPUFREQ_POLICIES
do
	echo Setting userspace governor to cluster $i ...
	echo userspace > /sys/devices/system/cpu/cpufreq/policy${i}/scaling_governor
done

for i in $CPUFREQ_POLICIES
do
	echo Setting cluster $i frequency to $CPUFREQ_FREQ ...
	echo $CPUFREQ_FREQ > /sys/devices/system/cpu/cpufreq/policy${i}/scaling_setspeed
done
