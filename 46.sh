#!/usr/bin/env bash
#Ping multiple hosts to check for reachability

if [[ "$1" == "-h" ]]; then
  echo "Usage: [hostname/ip] [subsequent hostname/ip]*"
  exit 0
fi

if [[ $# -eq 0 ]]; then
  echo "No arguments given, -h for usage."
  exit 1
fi

for arg in "$@"; do
  if ping -c 1 -W 2 "$arg" &> /dev/null; then
    echo "Host $arg is reachable."
  else
    echo "Host $arg is unreachable."
  fi
done
