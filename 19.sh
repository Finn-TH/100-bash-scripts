#!/usr/bin/env bash
#Script to change a text file to uppercase

if [[ "$1" == "-h" ]]; then
  echo "Usage: $0 [File]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument provided, -h for usage."
  exit 1
fi

if [[ ! -f "$1" ]]; then
  echo "Target $1 does not exist."
  exit 1
fi

if [[ ! -r "$1" ]]; then
  echo "Permission denied, target $1 could not be read."
  exit 1
fi

if [[ ! -w "$(dirname "$1")" ]]; then
  echo "Cannot write to $(dirname "$1"): permission denied."
  exit 1
fi

upperfile="${1}_UC"

if tr '[:lower:]' '[:upper:]' < "$1" > "$upperfile"; then
  echo "Converted target $1 to uppercase at $upperfile."
else
  echo "Failed to convert target $1"
  exit 1
fi
