#!/bin/bash
# Compare two numbers.
read -rp "First number: " a
read -rp "Second number: " b
if (( a > b )); then
    echo "$a is bigger"
elif (( a < b )); then
    echo "$b is bigger"
else
    echo "They are equal"
fi
