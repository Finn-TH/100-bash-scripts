#!/usr/bin/env bash
#Script to list all accounts on system

output="users.txt"

if [[ "$1" == "-h" ]]; then
  echo "Script outputs all users to a file.txt"
  exit 0
fi

if [[ $# -ne 0 ]]; then
  echo "This script takes no arguments. -h for usage."
  exit 1
fi

if [[ ! -w "$(dirname "$output")" ]]; then
  echo "Cannot write to output directory."
  exit 1
fi

getent passwd | cut -d ':' -f1 > "$output"
echo "Saved all user accounts on system in $output"
