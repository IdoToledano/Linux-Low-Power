#!/bin/sh

set -e

# Display a summary of the state of all devices on the machine
echo GenPD summary:
cat /sys/kernel/debug/pm_genpd/pm_genpd_summary

echo

# Display devices that belong to the same power domain
echo GPU0 pwoer domain devices:
cat /sys/kernel/debug/pm_genpd/gpu0-pid0/devices

echo

# Display power domain possible idle states & time spent info
echo GPU0 power domain idle states:
cat /sys/kernel/debug/pm_genpd/gpu0-pid0/idle_states

