#!/usr/bin/env bash

read -p "Are you sure you want to proceed? (y/n) " answer
case "$answer" in
y|Y|yes|YES)
echo "Proceeding with operation..."
echo "ok thank you, you said yes"
;;
n|N|no|NO)
echo "Operation cancelled."
;;
*)
echo "Invalid response. Please answer yes or no or related
letters."
;;
esac
