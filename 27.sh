#!/usr/bin/env bash

#Script to delete user account on linux

if [[ "$1" == "-h" ]]; then
  echo "Usage: [username]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No argument provided, -h for usage."
  exit 1
fi

if [[ $# -ne 1 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

if ! id "$1" &>/dev/null; then
  echo "User does not exist."
  exit 1
else
  if sudo userdel -- "$1"; then
    echo "Successfully deleted user $1"
  else
    echo "Failed to delete user $1"
    exit 1
  fi
fi
