#!/usr/bin/env bash
#Script to backup a directory into timestamped archive

if [[ "$1" == "-h" ]]; then
  echo "Usage: [target directory]"
  exit 0
fi

if [[ "$#" -ne 1 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

if [[ ! -d "$1" ]]; then
  echo "Target is not a directory, -h for usage."
  exit 1
fi

targetdir=$(basename "$1")
timestamp=$(date +%Y-%m-%d)
archive="${targetdir}_${timestamp}.tar.gz"

if [[ -e "$archive" ]]; then
  echo "Archive $archive already exists. Aborting."
  exit 1
fi

if tar -czf "$archive" "$1"; then
  echo "Backup successful!"
else
  echo "Backup error, try again!"
  exit 1
fi
