#!/usr/bin/env bash
#Script to find all empty files and directories

dir="${1:-.}"

if [[ ! -d "$dir" ]]; then
  echo "Target directory: $dir does not exist."
  exit 1
fi

found=false
while IFS= read -r -d '' stuff; do
  if [[ $found == false ]]; then
    echo "Empty Files & Directories:"
    found=true
  fi
  echo "$stuff"
done < <(find "$dir" -mindepth 1 -empty -print0)

if [[ $found == false ]]; then
  echo "Empty Files & Directories found in $dir: None"
fi
