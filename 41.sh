#!/usr/bin/env bash
#Script to monitor memory usage in real time

#For loop with free, dont think top works

for i in {1..5}; do
  clear
  free -h | awk '{print "Free Mem: "$3, "Available Mem: $7"}'
  sleep 1
done
