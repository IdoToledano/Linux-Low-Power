#!/bin/sh

set -e

CPU_QOS_LATENCY=${CPU_QOS_LATENCY:-0x00400000}

# Set CPU QoS
echo Opening CPU QoS interface ...
exec 3<>/dev/cpu_dma_latency

# Set latency to around $CPU_QOS_LATENCY us
echo Setting current process latency to $CPU_QOS_LATENCY us ...
echo $CPU_QOS_LATENCY >&3

