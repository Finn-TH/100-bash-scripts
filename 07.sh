#!/usr/bin/env bash

if [[ -z "$1" ]]; then
  echo "No argument provided."
  exit 1
fi

file="$1"

if [[ -d "$file" ]]; then
  echo "Target file is a directory."
  exit 1
fi

if [[ -f "$file" ]]; then
  echo "File: $file exists."
  [[ -w "$file" ]] && echo "Is writable" || echo "Is not writable"
  [[ -r "$file" ]] && echo "Is readable" || echo "Is not readable"
  [[ -x "$file" ]] && echo "Is executable" || echo "Is not executable"
else
  echo "File: $file does not exist"
fi
