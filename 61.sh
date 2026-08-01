#!/usr/bin/env bash

threshold=30
used_pct=$(df / --output=pcent | tail -1 | tr -dc '0-9')
if [ "$used_pct" -gt "$threshold" ]; then
subject="Disk Space Alert: $(hostname) at ${used_pct}%"
body="Warning: $(hostname)'s root partition is ${used_pct}% full."
echo "$body" | mail -s "$subject" talhasaifmalik@gmail.com
echo "Alert email sent. ($used_pct% used)"
else
echo "Disk usage is $used_pct%, below threshold."
fi
