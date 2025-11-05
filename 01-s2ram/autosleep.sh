#!/bin/sh

set -e

SLEEP_TIMEOUT=${SLEEP_TIMEOUT:-10}
WAKEUP_LOCK_NAME={WAKEUP_LOCK_NAME:-s2ram_lock}

# Timeout is in nanoseconds
WAKEUP_LOCK_TIMEOUT=$(( $SLEEP_TIMEOUT * 1000000000 ))

# Set $WAKEUP_LOCK_NAME wakeup lock with timeout of $WAKEUP_LOCK_TIMEOUT nanoseconds
echo Setting lock $WAKEUP_LOCK_NAME with timeout $SLEEP_TIMEOUT seconds ...
echo $WAKEUP_LOCK_NAME $WAKEUP_LOCK_TIMEOUT > /sys/power/wake_lock

do_print_date() {
    while true
        do
            date
            sleep 1
    done
}

do_print_date &
PRINT_PID=$!

# Activate autosleep
echo Activating autosleep \(suspend to RAM\) ...
echo mem > /sys/power/autosleep

# Now a wakeup source is needed to activate
echo Waiting for autosleep to start ...
sleep $SLEEP_TIMEOUT 1

# Disable autosleep
echo Disabling autosleep ...
echo off > /sys/power/autosleep
kill $PRINT_PID
