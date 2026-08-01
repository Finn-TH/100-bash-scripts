#!/usr/bin/env bash
#Script to split large file into smaller parts (by line)

if [[ "$1" == "-h" ]]; then
  echo "Usage: [target file] [line n to split by]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument provided, -h for usage."
  exit 1
fi

if [[ ! -f "$1" ]]; then
  echo "Target $1 does not exist."
  exit 1
fi

if [[ ! -r "$1" ]]; then
  echo "Permission denied, unable to read target $1"
  exit 1
fi


file="$1"
splitby="${2:-1000}"

if [[ ! "$splitby" =~ ^[1-9][0-9]*$ ]]; then
  echo "Invalid line count."
  exit 1
fi

if [[ ! -w "$(dirname "$file")" ]]; then
  echo "Cannot write to $(dirname "$file"): permission denied."
  exit 1
fi


split -l "$splitby" -e "$file" "${file}_part_"
echo "Split  $file into files with $splitby each."
