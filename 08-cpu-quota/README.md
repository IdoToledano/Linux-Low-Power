# CPU Quota

## Info

It is possible to restrict a task to consume a maximal time slice for a given time period, e.g. 100ms time slice every time period of 500ms, using the cgroup interface.

## Notes

The quota is defined for a group of tasks, which can, ofcourse, consist of a single task. To restrict a group to use more than one CPU, simply give it more quota than that of a single CPU, e.g. 100ms quota for a period of 50ms will result in a quota of 2 CPUs. The examples shown here are using cgroup v1, for cgroup v2 the commands will differ a bit.

## Setup

Requires kernel configs `CONFIG_CGROUPS`, `CONFIG_FAIR_GROUP_SCHED`, `CONFIG_CFS_BANDWIDTH` to be turned on.

## Usage Example

```bash
# Mount cgroup filesystem
mount -t cgroup none /sys/fs/cgroup

# Create cgroup named `foo`
mkdir /sys/fs/cgroup/foo && cd /sys/fs/cgroup/foo

# Restrict group's timeslice to 10ms per 50ms
echo 10000 > cpu.cfs_qutoa_us # quota = 10ms
echo 50000 > cpu.cfs_period_us # period = 50ms


# Add process with $PID to `foo` group
echo $PID > tasks

# Now task with pid $PID will use maximum of 20% of 1 CPU
```

## Resources

For more information about CPU Quota, see: `linux/Documentation/scheduler/sched-bwc.rst`


