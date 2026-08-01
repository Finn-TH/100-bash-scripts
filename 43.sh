#!/usr/bin/env bash
#Script to warn if disk usage is exceeded a threshold

if [[ "$1" == "-h" ]]; then
  echo "Usage: [Disk Usage Threshold %]  [Target: Default /]"
  exit 0
fi

if [[ "$#" -gt 2 ]]; then
  echo "Invalid number of arugments, -h for usage."
  exit 1
fi

if [[ -n "$1" && ! "$1" =~ ^[0-9]+$ ]]; then
  echo "Threshold must be a whole number."
  exit 1
fi

threshold="${1:-50}"
target="${2:-/}"

if [[ ! -d "$target" ]]; then
  echo "Target $target does not exist."
  exit 1
fi

usedspace=$(df "$target" | awk 'NR==2 {print $5}' | tr -dc '0-9')

if [[ "$usedspace" -gt "$threshold" ]]; then
  echo "Warning: Disk Usage $usedspace. Above threshold of $threshold at target $target"
else
  echo "Disk Usage is $usedspace. Within threshold of $threshold at target $target"
fi
