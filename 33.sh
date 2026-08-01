#!/usr/bin/env bash
#Script to change file ownership

if [[ "$1" == "-h" ]]; then
  echo "Usage: [New Owner] [New Group] [Target File]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No arguments provided, -h for usage."
  exit 1
fi

if [[ "$#" -ne 3 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

if [[ ! -f "$3" ]]; then
  echo "Target $3 does not exist."
  exit 1
fi

if ! id "$1" &>/dev/null; then
  echo "User $1 does not exist."
  exit 1
fi

if ! getent group "$2" &>/dev/null; then
  echo "Group $2 does not exist."
  exit 1
fi

if sudo chown "$1":"$2" -- "$3"; then
  echo "Successfully changed file $3 ownership to $1 and group to $2."
else
  echo "File $3 change unsuccessful."
  exit 1
fi
