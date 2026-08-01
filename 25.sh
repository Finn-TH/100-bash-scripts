#!/usr/bin/env bash

#Script to Check if user exists on system

if [[ "$1" == "-h" ]]; then
  echo "Usage: [username]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument provided, -h for usage."
  exit 1
fi

if [[ $# -ne 1 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

if id "$1" &>/dev/null; then
  echo "User: $1 exists."
else
  echo "User $1 does not exist."
fi
