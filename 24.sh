#!/usr/bin/env bash
#Script to add line numbers to a file


if [[ "$1" == "-h" ]]; then
  echo "Usage: [File]"
  exit 0
fi

if [[ "$#" -ne 1 ]]; then
  echo "Invalid number of arguments, -h for usage."
  exit 1
fi

if [[ ! -f "$1" ]]; then
  echo "Target $1 does not exist."
  exit 1
fi

if [[ ! -r "$1" ]]; then
  echo "Permission denied, unable to read target $1."
  exit 1
fi

if [[ ! -s "$1" ]]; then
  echo "Target $1 is empty."
  exit 1
fi

if [[ ! -w "$(dirname "$1")" ]]; then
  echo "Cannot write to $(dirname "$1"): permission denied."
  exit 1
fi

if cat -n "$1" > "${1}_lined"; then
  echo "Successfully added line numbers to $1."
else
  echo "Failed to process $1."
  exit 1
fi
