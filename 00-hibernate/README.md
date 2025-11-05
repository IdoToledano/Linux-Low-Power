# Hibernation (Suspend-to-Disk)

## Info

Create system snapshot on persistent storage, cut power from almost all hardware components (except for the wakeup devices, if supported & configured). When woken up/powered up, read snapshot, stop all activity, jump to special area (trampoline) in the hibernation snapshot, resume system state.

# Notes

Hibernation requires CPU architecture-specific low-level code for the system to resume, thus it is not supported on all platforms, but it is supported on most. Requires either a swapfile or a swap partition, for the snapshot image.

# Setup

Requires kernel config `CONFIG_HIBERNATION` to be turned on. Reuqires either a swapfile or a swap partition to be configured.

# Usage Example

```bash
# Should see `disk` if hibernation is supported
cat /sys/power/state

#List supported options for hibernation
cat /sys/power/disk

# Set hibernation with wakup sources as hibernation method
echo platform > /sys/power/disk

# Set hibernation without wakeup sources
echo shutdown > /sys/power/disk

# Enter hibernation
echo disk > /sys/power/state
```

# Resources
For more information about the different hibernation methods, see: `linux/Documentation/admin-guide/pm/sleep-states.rst`. For more information about swapfiles and partitions, see: `man swapon`, `man mksswap`, `man fstab`.


