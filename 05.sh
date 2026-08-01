#!/usr/bin/env bash

#Script to batch rename file extensions

if [[ "$1" == "-h" || "$1" == "--h" || "$1" == "-help" || "$1" == "--help" ]]; then
  echo "Usage: Enter two arguments EG: ./05.sh txt jpg"
  exit 0
fi

if [[ "$#" -eq 0 ]]; then
  echo "No arguments provided."
  exit 1
elif [[ $# -eq 1 ]]; then
  echo "Missing 2nd argument."
  exit 1
elif [[ $# -gt 2 ]]; then
  echo "Invalid number of arguments."
  exit 1
fi


oldext="$1"
newext="$2"

for file in *."$oldext"; do

  if [[ ! -e "$file" ]]; then
    echo "Files with extension $oldext do not exist"
    exit 1
  elif [[ -d "$file" ]]; then
    echo "Target '$file' is a directory, skipping.."
    continue
  fi
  newfile="${file%.$oldext}.$newext"
  
  if [[ -e "$newfile" ]]; then
    echo "Target: '$newfile' already exists! Skipping '$file'"
    continue
  fi

  mv -- "$file" "$newfile"
  echo "File '$file' renamed to '$newfile'"
done

