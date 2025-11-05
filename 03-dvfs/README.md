# DVFS (Dynamic Voltage and Frequency Scaling)

## Info

CPUs today usually operating in different frequenices and voltages configurations, giving the option to choose between performance and power consumption. A pair of valid voltage and frequency that the CPU can operate in is called an Operating Performance Point (OPP). DVFS allows changing CPU cluster's (group of CPUs) OPP to control their performance/power-consumption, to a specific OPP, or dynamically (e.g. based on system load), via governors.

## Notes

Cores that belong to the same cluster, always have the same OPP. The default governor is the `ondemand` governor, but it can be changed in the kernel kconfig. Alternatively to the sysfs approach, there are userspace tools called `cpufreq-info`, `cpufreq-set` to display & control dvfs configurations.

## Setup

Requires kernel configs `CONFIG_CPU_FREQ`, `CONFIG_PM_OPP` to be turned on.

## Usage Example

```bash
# Display available governors for cluster <N>
cat /sys/devices/system/cpu/cpufreq/policyN/scaling_available_governors

# Display current governor for cluster <N>
cat /sys/devices/system/cpu/cpufreq/policyN/scaling_governor

# Display current frequency for cluster <N>
cat /sys/devices/system/cpu/cpufreq/policyN/scaling_cur_freq

# Set <GOVERNOR> for cluster <N>
echo <GOVERNOR> > /sys/devices/system/cpu/cpufreq/policyN/scaling_governor

# Set <FREQUENCY> for cluster <N>
echo userspace > /sys/devices/system/cpu/cpufreq/policyN/scaling_governor
echo <FREQUENCY> > /sys/devices/system/cpu/cpufreq/policyN/scaling_setpeed
```

# Resources
For more information about OPP, see: `linux/Documentation/power/opp.rst`. For more information about DVFS, see: `linux/Documentation/admin-guide/pm/cpufreq.rst`

