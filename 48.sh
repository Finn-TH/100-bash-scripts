#!/usr/bin/env bash
#Script to download a webpage with curl

if [[ "$1" == "-h" ]]; then
  echo "$0 [url]"
  exit 0
fi

if [[ -z "$1" ]]; then
  echo "Invalid argument, -h for usage."
  exit 1
fi

if [[ "$#" -ne 1 ]]; then
  echo "Invalid argument, -h for usage."
  exit 1
fi

url="$1"

if [[ "$url" != *"://"* ]]; then
  url="https://${url}"
fi

no_scheme="${url#*://}"
no_path="${no_scheme%%/*}"
name="${no_path%.*}"

if [[ -z "$name" ]]; then
  echo "Could not determine a filename from URL: $url"
  exit 1
fi

output="${name}.html"

if [[ -e "$output" ]]; then
  read -rp "$output already exists. Overwrite? [y/N] " confirm
  if [[ "$confirm" != [yY]* ]]; then
    echo "Aborted."
    exit 1
  fi
fi

if curl -sS -o "$output" "$url"; then
  echo "Downloaded $url to $output"
else
  echo "Failed to download $url"
  exit 1
fi
