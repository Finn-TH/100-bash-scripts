#!/usr/bin/env bash
#Script to print section from a file:

if [[ "$1" == "-h" ]]; then
  echo "Usage: [File] range [Start] [End]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument given, -h for usage."
  exit 1
fi

if [[ "$#" -ne 3 ]]; then
  echo "Invalid arguments, -h for usage."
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

sed -n "/$2/,/$3/p" "$1"
