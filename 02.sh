#!/usr/bin/env bash

#script 02, create directory if it doesn't exist

mydir="./mydir"

if [[ ! -d "$mydir" ]]; then
  mkdir "$mydir"
  echo "$mydir created."
else
  echo "$mydir already exists."
  exit 0
fi
