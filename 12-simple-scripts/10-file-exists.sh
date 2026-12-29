#!/bin/bash
# Does a file exist?
read -rp "File name: " file
if [[ -f $file ]]; then
    echo "$file exists"
elif [[ -d $file ]]; then
    echo "$file is a folder"
else
    echo "$file does not exist"
fi
