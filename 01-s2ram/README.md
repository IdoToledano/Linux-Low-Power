# Suspend-to-RAM

## Info

Save the state of all devices on the RAM, put them into low-power mode, and put RAM on self-refresh mode to retain its content.

## Notes

## Setup

Requires kernel config `CONFIG_SUSPEND` to be turned on.

## Usage Example

```bash
# Should see `mem` if sleep is supported
cat /sys/power/state

# List supported options for sleep (should see `deep` if s2ram is supported)
cat /sys/power/mem_sleep

# Set s2ram as sleep method
echo deep > /sys/power/mem_sleep

# Enter s2ram
echo mem > /sys/power/state
```

## Resources
For more information about the different sleep/suspend methods, see: `linux/Documentation/admin-guide/pm/sleep-states.rst`.
