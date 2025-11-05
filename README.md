# Low Power - Linux

This repo contains some guides & examples on how to achieve different power-saving techniques on Linux.

## Usage

- Each part contains `README.md` file with explanations about the power-saving technique, and example scripts
- The parts are (roughly) ordered from maximal power-saving options to minimal
    - NOTE: The order is by no accurate metric, only by experiments on my board. Might differ by a lot on different platforms

It is suggested to try this out by connecting your board of choice to a power source that displays power usage, or any other method that allows power consumption estimations.

## NOTES

This repo was written with embedded context in mind, where power-saving can be crucial. The information here should allow you to easily pick and choose whatever works best for your use-case. It should also be noted that vendor support for the techniques mentioned here might be missing, and you would need to implement them yourself, by using the tools given by your vendor.

Also, nothing comes without a cost - there is a tradeoff between power-saving and performance. You should not blindly use every possible power-saving technique, and should instead tailor it to your specific use-case. For example, let's consider the following, simplified scenario:

- Your board is designed to complete a number of incoming tasks during the day, and can sleep in between
- Your board consumes 0.5W of power when in sleep mode
- Your board consumes 8W of power normally when working on a task, taking an average of 10 seconds to complete each task
- Your board consumes 6W of power when working on a task using various power-saving methods, taking an average of 15 seconds to complete each task

In this hypothetical scenario, for each 15 seconds time-frame, the board uses less power when it's completing tasks quickly, and then enters sleep-mode ((8W * 10s) + (0.5W * 5s) = 82.5Ws), rather than working for the full time frame (6W * 15s = 90Ws). It's important to find the correct balance.

## TODO

Add info on the following topics:

- Energy Aware Scheduling (EAS)
- Clock Gating
- ACPI
