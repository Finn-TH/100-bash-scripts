#!/usr/bin/env bash
#Script to extract columns in csv file

if [[ "$1" == "-h" ]]; then
  echo "Usage: [column numbers (1,2)] [target file]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No arguments provided."
  exit 1
fi

if [[ $# -gt 2 ]]; then
  echo "Invalid number of arguments."
  exit 1
fi

if [[ ! -f "$2" ]]; then
  echo "Target $2 does not exist."
  exit 1
fi

if [[ ! -r "$2" ]]; then
  echo "Target $2 permission denied, unable to read."

if [[ ! "$1" =~ ^[1-9][0-9]+(,[1-9][0-9]+)*$ ]]; then
  echo "Invalid column format. Use comma-seperated numbers e.g 1,4"
  exit 1
fi

cut -d ',' -f"$1" "$2"
