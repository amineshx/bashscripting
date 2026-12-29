#!/bin/bash
# Read "name score" lines: print each, who passed, the average and the best.
file=data/scores.txt
total=0
count=0
best_name=""
best_score=0
while read -r name score; do
    if (( score >= 10 )); then
        echo "$name: $score  passed"
    else
        echo "$name: $score  failed"
    fi
    total=$((total + score))
    count=$((count + 1))
    if (( score > best_score )); then
        best_score=$score
        best_name=$name
    fi
done < "$file"
echo "Average: $((total / count))"
echo "Best: $best_name with $best_score"
