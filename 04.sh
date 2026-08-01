#!/usr/bin/env bash

#script 04: Backup to directory

filepattern="*.txt*"
backupdir="backups"
mkdir -p "$backupdir"

if [[ "$#" -eq 0 ]]; then
  echo "No argument provided."
  exit 1
fi

for arg in "$@"; do
  
  if [[ -f "$arg" && "$arg" == $filepattern ]]; then
    if cp "$arg" "$backupdir"; then
      echo "$arg:Backed up"
      rm "$arg"
    else
      echo "$arg:Not Backed up..skipping removal"
    fi
  else 
    if [[ ! -f "$arg" ]]; then
      echo "$arg is not a file, skipping.."
    elif [[ "$arg" != $filepattern ]]; then
      echo "$arg does not match approved pattern, skipping.."
    fi
  fi
done
