# Device Power Management

## Info

Allow the device to put itself into low-power mode via sysfs `power/control` file. A value of `auto` means the devices is subject to automatic power management, and a value of `on` means the device should always be on.

## Notes

By default, the control value should be `auto`

## Setup

Per device.

## Usage Example

```bash
# Display device current operation mode
cat /sys/devices/.../power/control

# Force device to stay on
echo on > /sys/devices/.../power/control

# Allow device to put itself to low-power mode
echo auto > /sys/devices/.../power/control

# Set delay of 10ms, after which the device should enter low-power mode
echo 10 > /sys/devices/.../power/autosusepnd_delay_ms
```

## Resources

For more information about device runtime power management, see: `linux/Documentation/driver-api/pm/devices.rst`, `linux/Documentation/power/runtime_pm.rst`



