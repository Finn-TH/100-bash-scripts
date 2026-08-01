#!/usr/bin/env bash
#Script to change permissions of directory (Recursive)

if [[ "$1" == "-h" ]]; then
  echo "Usage: [Octal permissions for directory] [Octal permissions for file] [Target directory]"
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

if [[ ! "$1" =~ ^[0-7]{3}$ ]]; then
  echo "Invalid permissions."
  exit 1
fi

if [[ ! "$2" =~ ^[0-7]{3}$ ]]; then
  echo "Invalid permissions."
  exit 1
fi

if [[ ! -d "$3" ]]; then
  echo "Target directory does not exist."
  exit 1
fi

if find "$3" -type d -exec chmod "$1" {} \; && find "$3" -type f -exec chmod "$2" {} \;; then
  echo "Permissions set $1 for directory $3 and $2 for files within."
else
  echo "Permissions change failed to execute."
  exit 1
fi
