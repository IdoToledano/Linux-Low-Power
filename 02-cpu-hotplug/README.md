# CPU Hotplugging

## Info

Shutdown & powerup CPU cores on-the-fly, while the system is active.

## Notes

Obviously, at least one CPU core must be active

## Setup

Requires kernel config `CONFIG_HOTPLUG_CPU` to be turned on.

## Usage Example

```bash
# Display info about all available CPUs
cat /proc/cpuinfo

# Display available CPU cores
cat /sys/devices/system/cpu/present

# Display online CPU cores
cat /sys/devices/system/cpu/online

# Display offline CPU cores
cat /sys/devices/system/cpu/offline

# <N> is the CPU-core number
# Kill a specific CPU core
echo 0 > /sys/devices/system/cpu/cpuN/online

#Activate a specific CPU core
echo 1 > /sys/devices/system/cpu/cpuN/online
```

# Resources
For more information about CPU hotplugging, see: `linux/Documentation/core-api/cpu_hotplug.rst`


