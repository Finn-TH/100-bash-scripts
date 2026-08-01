#!/usr/bin/env bash
#Script to list top 5 Memory consuming processes

top5procs=$(ps au | awk '{print $2,$4}' | head -n6 )
echo "Top 5 Memory Processes:"
echo "$top5procs"
