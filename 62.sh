#!/usr/bin/env bash
echo "System Information Report for $(hostname)"
echo "----------------------------------------"
echo "Date and Time: $(date)"
echo "Uptime: $(uptime -p)" # pretty uptime
echo "Logged-in Users: $(who | wc -l)"
echo "Memory - Free/Total: $(free -h | awk '/Mem:/ {print $4 "/"
$2}')"
echo "Disk / Usage: $(df -h / | awk 'NR==2 {print $3 " used of " $2 "
(" $5 " utilized)"}')"
