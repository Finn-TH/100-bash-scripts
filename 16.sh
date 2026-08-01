#!/usr/bin/env bash
#Script to remove duplicate lines from a file/files

if [[ "$1" == "-h" ]]; then
  echo "Usage: [target file]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument provided, -h for usage."
  exit 1
fi

for file in "$@"; do
  
  if [[ ! -f "$file" ]]; then
  echo "Target $file does not exist or is not a file."
  continue
  fi

  if [[ ! -r "$file" ]]; then
  echo "Target $file permission denied, unable to read."
  continue
  fi

  if [[ ! -w "$(dirname "$file")" ]]; then
  echo "Permission denied, unable to write in $(dirname "$file")"
  continue
  fi  

  sortedfile="${file}_sorted"
  
  if [[ -f "$sortedfile" ]]; then
    read -rp "$sortedfile already exists, Overwrite? (y/n): " confirm
    if [[ "$confirm" = [yY]* ]]; then
      echo "Overwriting $sortedfile.."
    else
      echo "Skipping $sortedfile.."
      continue
    fi
  fi

  if [[ ! -s "$file" ]]; then
    echo "$file is empty, skipping.."
    continue
  fi

  sort -u "$file" > "$sortedfile"
  echo "succesfully sorted $file to $sortedfile"
done
