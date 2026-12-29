#!/bin/bash
# How many files and folders are in a folder?
folder=${1:-.}
files=0
folders=0
for item in "$folder"/*; do
    if [[ -f $item ]]; then
        files=$((files + 1))
    elif [[ -d $item ]]; then
        folders=$((folders + 1))
    fi
done
echo "$folder has $files files and $folders folders"
