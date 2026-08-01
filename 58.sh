#!/usr/bin/env bash
#Script to Generate a random password

if [[ "$1" == "-h" ]]; then
  echo "Usage: [Password Length]"
  exit 0
fi

if [[ "$#" -ne 1 ]]; then
  echo "Invalid argument, -h for usage."
  exit 1
fi

if [[ -z "$1" ]]; then
  echo "Invalid argument, -h for usage."
  exit 1
fi

passlen="$1"
password=$(tr -dc )
