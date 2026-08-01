#!/usr/bin/env bash

#Script to add user to a group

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
  echo "User $1 is already in group $2"
  exit 0
fi

if sudo usermod -aG -- "$2" "$1"; then
  echo "Successfully added user $1 to group $2"
else
  echo "Failed to add user $1 to group $2"
  exit 1
fi
