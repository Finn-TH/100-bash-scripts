#!/usr/bin/env bash


if [[ "$#" -eq 0 ]]; then
  echo "No argument provided."
  exit 1
fi


for args in "$@"; do
  
  if [[ -d "$args" ]]; then
    echo "$args already exists. Overwrite? (y/n)"
    read -r choice
    if [[ "$choice" == [yY]* ]]; then
      rm -r "$args"
      mkdir "$args"
      echo "directory: $args created"
    else
      echo "Overwrite on $args aborted."
      continue
    fi
  else
    mkdir -p "$args"
    echo "directory: $args created"
  fi
done
exit 0
