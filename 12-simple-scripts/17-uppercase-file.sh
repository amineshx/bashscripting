#!/bin/bash
# Make an UPPERCASE copy of a file.
file=${1:-data/story.txt}
new_file=/tmp/upper.txt
tr 'a-z' 'A-Z' < "$file" > "$new_file"
echo "Saved in $new_file:"
cat "$new_file"
