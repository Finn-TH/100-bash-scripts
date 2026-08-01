#!/usr/bin/env bash
#Script to scan ports supplied by user

if [[ "$1" == "-h" ]]; then
  echo "Usage: [host] [port] [subsequent ports*]"
  exit 0
fi

if [[ "$1" -lt 2 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

host="$1"
shift

for port in "$@"; do
  if nc -z -w2 "$host" "$port" &>/dev/null; then
    echo "Port $port on $host is open."
  else
    echo "Port $port on $host is closed."
  fi
done
