#!/usr/bin/env bash

#Script to replace word in a file

if [[ $1 == "-h" ]]; then
  echo "Usage: [word to replace] [word replacement] [target file]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No arguments provided, -h for usage."
  exit 1
fi

if [[ $# -lt 3 ]] || [[ $# -gt 3 ]]; then
  echo "Invalid number of arguments, -h for usage."
  exit 1
fi

if [[ ! -f "$3" ]]; then
  echo "Target file: $3 doesn't exist"
  exit 1
fi

word="$1"
replacement="$2"
file="$3"

if [[ ! -r "$file" ]] || [[ ! -w "$file" ]]; then
  echo "Target file $file permission denied. Read/Write"
  exit 1
fi

if sed -i.bak "s|$word|$replacement|g" "$file"; then
  echo "Successfully replaced all occurances of $word with $replacement in $file"
else
  echo "Failed to replace $word in $file"
  exit 1
fi
