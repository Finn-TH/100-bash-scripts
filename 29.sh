#!/usr/bin/env bash
#Script to check if user belongs to a certain group

if [[ "$1" == "-h" ]]; then
  echo "Usage: [username] [groupname] "
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument provided, -h for usage."
  exit 1
fi

if [[ $# -ne 2 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

if ! id "$1" &>/dev/null; then
  echo "User does not exist."
  exit 1
fi

if ! getent group "$2" &>/dev/null; then
  echo "Group does not exist."
  exit 1
fi

if id -nG "$1" | grep -qw "$2"; then
  echo "User $1 is in group $2"
  exit 0
else
  echo "User $1 is not in group $2"
  exit 1
fi

