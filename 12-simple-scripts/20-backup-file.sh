#!/bin/bash
# Copy a file and add today's date to the copy's name.
file=${1:-data/scores.txt}
today=$(date +%Y-%m-%d)
copy="/tmp/$(basename "$file").$today.bak"
cp "$file" "$copy"
echo "Copied $file to $copy"
