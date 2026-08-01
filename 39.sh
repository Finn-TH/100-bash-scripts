#!/usr/bin/env bash
#Script to display top 5 CPU Consuming Processes
top5procs=$(ps au | awk '{print $2,$3}' | head -n6 )
echo "Top 5 CPU Consuming Processes:"
echo "$top5procs"
