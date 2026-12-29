#!/bin/bash
# Say if a number is even or odd.
read -rp "Enter a number: " n
if (( n % 2 == 0 )); then
    echo "$n is even"
else
    echo "$n is odd"
fi
