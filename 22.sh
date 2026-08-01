#!/usr/bin/env bash
#Script to remove blank lines from a file

if [[ "$1" == "-h" ]]; then
  echo "Usage: [File]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument given, -h for usage."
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

if [[ ! -w "$(dirname "$1")" ]]; then
  echo "Cannot write to $(dirname "$1"): permission denied."
  exit 1
fi

output="${1}_blankremoved"

grep -v '^$' "$1" > "$output"

if [[ $? -eq 2 ]]; then
  echo "Error processing $1."
  exit 1
fi
echo "Successfully removed blank lines from $1."
