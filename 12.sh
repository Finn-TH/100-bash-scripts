#!/usr/bin/env bash
#Script to backup a file with a timestamp


if [[ -z "$1" ]]; then
  echo "No argument provided."
  exit 1
fi

file="$1"

if [[ -d "$file" ]]; then 
  echo "Target is a directory."
  exit 1
fi

if [[ ! -f "$file" ]]; then
  echo "Target file does not exist."
  exit 1
fi

stampedfile="$(basename "$file")_$(date +%Y%m%d_%H%M%S).bak"

cp "$file" "$stampedfile"
echo "Backup created: $stampedfile"
