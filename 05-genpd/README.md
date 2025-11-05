# Generic Power Domains

## Info

Provides information about the different power domains on the system, and their status.

## Notes

## Setup

Requires `debugfs` to be mounted.

## Usage Example

```bash
# Display power domain possible idle states & time spent info
cat /sys/kernel/debug/pm_genpd/.../idle_states

# Display a summary of the state of all devices on the machine
cat /sys/kernel/debug/pm_genpd/pm_genpd_summary

# Display devices that belong to the same power domain
cat /sys/kernel/debug/pm_genpd/.../devices
```

## Resources

