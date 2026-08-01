#!/usr/bin/env bash
#script to file largest file in a directory
#edge cases: files with newline, 2 files same size. Will refactor to using find

dir="${1:-.}"

if [[ ! -d $dir ]]; then
  echo "Target directory: $dir does not exist"
  exit 1
fi

largest=$(ls -Sp "$dir" | grep -v / | head -1)

if [[ -z "$largest" ]]; then
  echo "No files found in $dir"
  exit 1
fi
echo "Largest file: $largest"
