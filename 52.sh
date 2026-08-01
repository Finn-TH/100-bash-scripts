#!/usr/bin/env bash
#Check Webtsite HTTP Status Code

url="http://example.com"
status=$(curl -s -o /dev/null -w "%{http_code}" "$url")

if [ "$status" -eq 200 ]; then
echo "$url is up (HTTP 200 OK)."
else
echo "$url returned HTTP $status."
fi
