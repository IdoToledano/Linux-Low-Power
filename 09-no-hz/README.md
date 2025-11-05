# NO_HZ

## Info

This kernel config omits scheduling-clock interrupts from idle CPUs, thus allowing the CPU to remain idle for longer periods of time, saving power. This is the default option.

## Notes

Related, but not power-saving related, is the `CONFIG_NO_HZ_FULL` config, which omits scheduling-clock interrupts from CPUs running a single task (because there is no other task to switch to). This can improve the latency of such tasks, as it won't be interrupted periodically by the scheduler. You can't set the boot CPU as a tickless CPU.

## Setup

Requires kernel config `CONFIG_NO_HZ_IDLE` to be turned on.

## Usage Example

## Resources

For more information about tickless CPUs, see: `linux/Documentation/admin-guide/pm/cpuidle.rst`, `linux/Documentation/timers/no_hz.rst`

