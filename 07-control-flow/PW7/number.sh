#!/bin/bash
# PW7 – 1: positive, negative or zero; refuse input that is not a number.
read -rp "Enter a number: " num
if [[ ! $num =~ ^-?[0-9]+$ ]]; then
    echo "Not a number: $num" >&2
    exit 1
fi
if (( num > 0 )); then echo "Positive"
elif (( num < 0 )); then echo "Negative"
else echo "Zero"
fi
