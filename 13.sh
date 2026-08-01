#!/usr/bin/env bash
#Script to count word occurances in a File

if [[ "$1" == "-h" ]] || [[ "$1" == "--help" ]]; then
  echo "Usage: $0 word file"
  exit 0
fi

if [[ -z "$1" ]] || [[ -z "$2" ]]; then
  echo "No arguments provided."
  exit 1
fi

if [[ ! -f "$2" ]]; then
  echo "$2 is not a file."
  exit 1
fi

if [[ ! -r "$2" ]]; then
  echo "Permission denied. Cannot read file $2"
  exit 1
fi

wordcount=$(grep -o "$1" "$2" | wc -l)
echo "File ["$2"] wordcount: $wordcount"
