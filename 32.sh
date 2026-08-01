#!/usr/bin/env bash
#Script to find files owned by a specific user

if [[ "$1" == "-h" ]]; then
  echo "Usage: $0 [user] [search path] default search path, current working directory, user is required."
  exit 0
fi

if [[ "$#" -lt 1 ]] || [[ "$#" -gt 2 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi
searchpath="${2:-.}"

if [[ ! -d "$searchpath" ]]; then
  echo "Target directory does not exist."
  exit 1
fi

if ! id "$1" &>/dev/null; then
  echo "Target user $1 does not exist."
  exit 1
fi

find "$searchpath" -type f -user "$1"
