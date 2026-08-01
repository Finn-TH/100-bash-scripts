#!/usr/bin/env bash
#Script to display disk usage of root directory

rootpercent=$(df -h / | awk 'NR ==2 {print $5}')
rootusage=$(df -h / | awk 'NR ==2 {print $3}')
disksize=$(df -h / | awk 'NR ==2 {print $2}')

echo "Root Directory usage: $rootusage, $rootpercent of Disk Space: $disksize"
