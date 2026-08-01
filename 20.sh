#!/usr/bin/env bash
#Script to merge 2 files into 1

if [[ "$1" == "-h" ]]; then
  echo "Merge Usage: [file1] [file2]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No arguments given, -h for usage."
  exit 1
fi

if [[ "$#" -ne 2 ]]; then
  echo "Invalid number of arguments, -h for usage."
  exit 1
fi

if [[ ! -f "$1" ]] || [[ ! -f "$2" ]]; then
  echo "Target file $1 or $2 does not exist."
  exit 1
fi

if [[ ! -r "$1" ]] || [[ ! -r "$2" ]]; then
  echo "Permission denied, unable to read target $1 or $2"
  exit 1
fi

if [[ ! -w "$(dirname "$1")" ]]; then
  echo "Permission denied, can't write to target $(dirname "$1")"
  exit 1
fi

outputfile="${1%.*}_${2%.*}_merged"

if paste "$1" "$2" > "$outputfile"; then
  echo "Successfully merged target files $1 and $2"
  exit 0
else
  echo "Failed to merge target files $1 and $2"
  exit 1
fi


