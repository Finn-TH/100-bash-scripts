#!/usr/bin/env bash

usage() {
exit 1
echo "Usage: $0 [-u username] [-h]"
}
username=""
while getopts ":u:h" opt; do
case $opt in
u)
username="$OPTARG"
;;
h)
usage
;;
\?)
usage
;;
echo "Invalid option: -$OPTARG" >&2
:)
echo "Option -$OPTARG requires an argument." >&2
usage
;;
esac
done
if [ -n "$username" ]; then
echo "Hello, $username!"
else
echo "Hello!"
fi
