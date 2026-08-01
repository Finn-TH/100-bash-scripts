#!/usr/bin/env bash

#Script to delete files older than 7 days
targetdir="$1"


if [[ -z "$targetdir" ]]; then
  currentfiles=$(find . -type f -mtime +7)
  if [[ -n "$currentfiles" ]]; then
    while IFS= read -r file; do
      rm -i "$file" < /dev/tty
    done <<< "$currentfiles"
  else
    echo "No files found."
  fi


elif [[ -n "$targetdir" ]]; then

  if [[ ! -d "$targetdir" ]]; then
  echo Target:"$targetdir" does not exist.
  exit 1
  fi

  targetfiles=$(find "$targetdir" -type f -mtime +7)
  
  if [[ -n "$targetfiles" ]]; then
    while IFS= read -r file; do
      rm -i "$file" < /dev/tty
    done <<< "$targetfiles" 
  else
    echo "No files found."
  fi
fi
