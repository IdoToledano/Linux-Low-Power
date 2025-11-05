# Quality of Service (QoS)

## Info

Define the expected Quaility of Service from a devicwe, meaning the maximal latency expected from the device (in microseconds). The higher the latency, the lower-power state the device can enter to, if supported. For the CPU specifically, there is a special device interface `/dev/cpu_dma_latency`. In general, the interface is either via `/sys/devices/.../power/pm_qos_resume_latency_us`, or device-specific.

## Notes

For CPU specifically, the task needs to hold the file descriptor to the latency device open in order for it to take effect.

## Setup

No setup required.

## Usage Example

```bash
# Open cpu latency device with file descriptor 3
exec 3<>/dev/cpu_dma_latency

# Set latency to around 4.2 seconds
echo 0x00400000 >&3

# Set device latency to 50us
echo 50 > /sys/devices/.../power/pm_qos_resume_latency_us
```

## Resources

For more infromation about the QoS interface, see: `linux/Documentation/power/pm_qos_interface.rst`

