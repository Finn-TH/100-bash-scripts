#!/usr/bin/env bash
#Script to get device IP

if [[ "$1" == "-h" ]]; then
  echo "$0 - no arguments, retrieves this device's public IP."
  exit 0
fi

ip=$(curl -s --max-time 5 https://ipecho.net/plain)

if [[ -n "$ip" ]]; then
  echo "Device IP: $ip"
else
  echo "Could not retrieve device IP, try again later."
  exit 1
fi
