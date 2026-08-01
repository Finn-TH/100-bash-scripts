#!/usr/bin/env bash
#Script to show system free and used memory

totalmem=$(free | grep -i "mem:" | awk '{print $2}')
freemem=$(free | grep -i "mem:" | awk '{print $3}')

echo "Total Memory: $totalmem"
echo "Free Memory: $freemem"
