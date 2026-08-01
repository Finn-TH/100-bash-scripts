#!/usr/bin/env bash
#Script to simulate interactive menu

if [[ "$1" == "-h" ]]; then
  echo "Usage: $0"
  exit 0
fi

while :
do
  echo "==== Interactive Menu ===="
  echo "1) Say HI"
  echo "2) Current Date & Time"
  echo "3) Exit"
  read -rp "Select Choice: " choice || exit 1

  case $choice in
    1) echo "Hello User!" ;;
    2) echo $(date) ;;
    3) exit 0 ;;
    *) echo "Invalid input" ;;
  esac
done
