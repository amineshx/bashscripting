#!/bin/bash
# Find the longest word in a file.
file=${1:-data/story.txt}
longest=""
for word in $(cat "$file"); do
    word=${word//[.,!?]/}            # remove punctuation
    if (( ${#word} > ${#longest} )); then
        longest=$word
    fi
done
echo "Longest word: $longest (${#longest} letters)"
