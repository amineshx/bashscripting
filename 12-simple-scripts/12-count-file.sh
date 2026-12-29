#!/bin/bash
# Count the lines, words and characters of a file.
file=${1:-data/story.txt}
lines=$(wc -l < "$file")
words=$(wc -w < "$file")
chars=$(wc -c < "$file")
echo "File:  $file"
echo "Lines: $lines"
echo "Words: $words"
echo "Chars: $chars"
