#!/usr/bin/env bash
#Script to create new user on linux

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

if id "$1" &>/dev/null; then
  echo "User already exists"
else
  sudo useradd -- "$1"

  if sudo useradd "$1"; then
    echo "Successfully created user $1"
  else
    echo "Failed to create user $1"
    exit 1
  fi
fi
