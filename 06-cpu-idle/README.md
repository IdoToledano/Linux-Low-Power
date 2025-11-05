# CPUIdle

## Info

When there is no task that should be running at the moment, the kernel runs a special task called the `idle` task, which basically does nothing. In that instance, we call the CPU that runs the `idle` task as `idle` CPU. It is possible to put `idle` CPU into a low-power mode. Like DVFS governors, there are CPUIdle governors that set the behaviour of entering CPU low-power mode when running the `idle` task.

## Notes

ARM CPUs support single low-power modes called WFI & WFE. On x86, there are multiple levels of low-power modes, where the CPUIdle module (and CPU QoS) makes more difference. The governor is shared among all CPUs. In relation to chapter 09 (tickless systems), there are CPUIdle governors that are better suited for tickless systems (e.g. the default `menu` governor), and others that are better suited for periodic ticks systems (e.g. the `ladder` governor).

## Setup

Requires kernel config `CONFIG_CPU_IDLE` to be turned on.

## Usage Example

```bash
# Display available governors
cat /sys/devices/system/cpu/cpuidle/available_governors

# Display current governor
cat /sys/devices/system/cpu/cpuidle/current_governor

# Set <GOVERNOR>
echo <GOVERNOR> > /sys/devices/system/cpu/cpuidle/current_governor
```

## Resources
For more information about CPUIdle, see: `linux/Documentation/admin-guide/pm/cpuidle.rst`
