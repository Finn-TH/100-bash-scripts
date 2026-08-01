#!/usr/bin/env bash
#Script to DNS Lookup

domain="example.com"

ip=$(host -t A "$domain" | awk '/has address/ {print $4}' | head -n1)

if [ -n "$ip" ]; then
echo "$domain resolves to $ip"
else
echo "Could not resolve $domain"
fi
