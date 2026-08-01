#!/usr/bin/env bash

#Script to count files and directories seperately

while getopts "dfth" opt; do

  case $opt in
    f) countfiles=true ;;
    d) countdirs=true ;;
    t) counttotal=true ;;
    h) echo "Usage: $0 -d -f -t [directory]" ; exit 0 ;;
    ?) echo "Invalid flag, -h for help." ; exit 1 ;;
  esac
done

if [[ $OPTIND -eq 1 ]]; then
  echo "No flags provided, -h for help."
  exit 1
fi

shift $((OPTIND -1))
dir="${1:-.}"

if [[ ! -d "$dir" ]]; then
  echo "Target directory: $dir doesn't exist"
  exit 1
fi

filecount=$(find $dir -type f | wc -l)
dircount=$(find $dir -mindepth 1 -type d | wc -l)

[[ $countfiles == true ]] && echo "File count: $filecount"
[[ $countdirs == true ]] && echo "Directory count: $dircount"
[[ $counttotal == true ]] && echo "File & Directory Total count: $(( filecount + dircount ))"


