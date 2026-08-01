#!/usr/bin/env bash
#Script to list all currently logged on users

if [[ "$1" == "-h" ]]; then
  echo "Usage: Prints List of currently logged on users."
  exit 0
fi

if [[ "$#" -ne 0 ]]; then
  echo "No arguments accepted, -h for usage."
  exit 1
fi

echo "Current users:"
users=$(who | awk '{print $2}' | sort -u)
if [[ -z "$users" ]]; then
  echo "No users currently logged in"
else
  echo "Current Users:"
  echo "$users"
fi
