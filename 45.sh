#!/usr/bin/env bash
#Script to ping a host to check connectivity.

if [[ "$1" == "-h" ]]; then
  echo "Usage: [hostame/host-ip]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument given, -h for usage."
  exit 1
fi

if ping -c 1 -W 2 "$1" &> /dev/null; then
  echo "Host $1 is reachable."
else
  echo "Host $1 is unreachable."
  exit 1
fi
