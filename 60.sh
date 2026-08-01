#!/usr/bin/env bash

input_file="new_users.txt"
while IFS= read -r username; do
if [ -z "$username" ]; then
continue # skip empty lines
fi
else
if id "$username" &>/dev/null; then
echo "User $username already exists, skipping."
sudo useradd -m "$username" && echo "Created user $username."
fi
done < "$input_file"
