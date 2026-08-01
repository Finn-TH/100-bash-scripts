#!/usr/bin/env bash
#Script to resolve domain mx records

domain="example.com"
echo "MX records for $domain:"
dig +short "$domain" MX
