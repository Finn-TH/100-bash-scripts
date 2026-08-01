#!/usr/bin/env bash
#Script to count lines words and characters in a file

if [[ "$1" == "-h" ]]; then
  echo "Usage: [target file]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No arguments provided, -h for usage."
  exit 1
fi

if [[ "$#" -gt 1 ]]; then
  echo "Invalid arguments. -h for usage."
  exit 1
fi

if [[ ! -f "$1" ]]; then
  echo "Target $1 does not exist."
  exit 1
fi

if [[ ! -r "$1" ]]; then
  echo "Permission denied. Unable to read target $1"
  exit 1
fi

lines=$(wc -l < "$1")
words=$(wc -w < "$1")
chars=$(wc -c < "$1")
echo "File: $1"
echo "Lines: $lines"
echo "Words: $words"
echo "Characters: $chars"


