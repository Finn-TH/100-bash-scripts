#!/usr/bin/env bash
#Script to Check if proccess is running

if [[ "$1" == "-h" ]]; then
  echo "Usage: $0 [process name]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "No arguments given, -h for usage."
  exit 1
fi

if [[ "$#" -ne 1 ]]; then
  echo "Invalid arguments, -h for usage."
  exit 1
fi

if ! systemctl list-unit-files --type=service 2>/dev/null | grep -qw "${1}.service"; then
  echo "'$1' is not a recognized systemd service on this system."
  exit 1
fi

if pgrep -x "$1" &>/dev/null; then
  echo "Process $1 is running."
else
  echo "Process $1 is not running."
  echo "Start process $1?"
  read -r confirm
  if [[ "$confirm" == [yY]* ]]; then
    if sudo systemctl start "$1"; then
      echo "Process $1 started."
    else
      echo "Could not start Process $1."
      exit 1
    fi
  else
    echo "Process $1 not started."
    exit 0
  fi
fi
