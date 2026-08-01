#!/usr/bin/env bash

#Script to check all items in current working directory, if they are a file or directory


shopt -s nullglob dotglob

count=0

for item in *; do

  if [[ "$item" == "$(basename "$0")" ]]; then
    continue
  fi

  ((count ++))

  if [[ -L "$item" ]]; then
    echo "$item(symbolic link)"

  elif [[ -d "$item" ]]; then
    echo "$item(directory)"

  elif [[ -c "$item" ]]; then
    echo "$item(character device)"

  elif [[ -b "$item" ]]; then
    echo "$item(block device)"

  elif [[ -S "$item" ]]; then
    echo "$item(local socket)"

  elif [[ -p "$item" ]]; then
    echo "$item(named pipe)"

  elif [[ -f "$item" ]]; then
    echo "$item(file)"

  else
    echo "$item is an unrecognized file type or is unreadable"
  fi

done

if [[ $count -eq 0 ]]; then
  echo "Current directory is empty"
fi
exit 0
