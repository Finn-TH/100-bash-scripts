#!/usr/bin/env bash
#Script to show network interface traffic controllers

if [[ "$1" == "-h" ]]; then
  echo "Usage: [interface name]"
  exit 0
fi

if [[ "$#" -ne 1 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

if [[ ! -d "/sys/class/net/$1" ]]; then
  echo "Interface $1 does not exist."
  exit 1
fi

rx_b=$(cat "/sys/class/net/$1/statistics/rx_bytes")
tx_b=$(cat "/sys/class/net/$1/statistics/tx_bytes")

echo "$1: Received $rx_b bytes, and Transmitted $tx_b bytes"
