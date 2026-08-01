#!/usr/bin/env bash

#Script to sum numbers in file with awk

if [[ "$1" == "-h" ]]; then
  echo "Usage: [File] [Column N]"
  exit 0
fi

if [[ "$#" -gt 2 ]] || [[ "$#" -lt 1 ]] ; then
  echo "Invalid number of arguments, -h for usage."
  exit 1
fi

if [[ ! -f "$1" ]]; then
  echo "Target $1 does not exist."
  exit 1
fi

if [[ ! -r "$1" ]]; then
  echo "Permission denied, unable to read target $1."
  exit 1
fi

if [[ ! -s "$1" ]]; then
  echo "Target $1 is empty."
  exit 1
fi

col="${2:-1}"

if [[ ! "$col" =~ ^[1-9][0-9]*$ ]]; then
  echo "Invalid column number."
  exit 1
fi

awk -v col="$col" '{ sum += $col } END { print sum }' "$1"
