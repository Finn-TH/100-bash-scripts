#!/usr/bin/env bash
#script to check disk usage of directory

dir="${1:-.}"

if [[ ! -d "$dir" ]]; then
  echo "Target: $dir does not exist."
  exit 1
fi

usage=$(du -sh "$dir")

echo "Directory [$dir] Total disk usage: ${usage%%$'\t'*}"
