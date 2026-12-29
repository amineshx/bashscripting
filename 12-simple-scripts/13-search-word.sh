#!/bin/bash
# Find the lines of a file that contain a word.
file=data/story.txt
read -rp "Word to search: " word
if grep -qi "$word" "$file"; then
    echo "Found in these lines:"
    grep -ni "$word" "$file"
else
    echo "'$word' is not in $file"
fi
