#!/usr/bin/env bash
#Script to check if a specific port is open on remote host


if [[ "$1" == "-h" ]]; then
  echo "Usage: [host] [port]"
  exit 0
fi

if [[ "$#" -ne 2 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

if nc -z -w2 "$1" "$2" &>/dev/null; then
  echo "Port $2 at host $1 is open."
else
  echo "Port $2 at host $1 is closed or invalid"
  exit 1
fi
