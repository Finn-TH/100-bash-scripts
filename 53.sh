#!/usr/bin/env bash
#Script to secure copy a file to remote server

local_file="backup.tar.gz"
remote_user="bobby"
remote_host="127.0.0.1"
remote_path="/home/bobby/"

if scp "$local_file" "${remote_user}@${remote_host}:${remote_path}";
then
echo "File $local_file copied to
${remote_user}@${remote_host}:${remote_path}"
else
echo "Failed to copy $local_file to $remote_host"
fi
