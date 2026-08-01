#!/usr/bin/env bash
#Script to display system load average

loadavg=$(uptime | awk -F'load average: ' '{print $2}')
echo "System Load Average: $loadavg"
