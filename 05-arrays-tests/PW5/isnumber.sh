#!/bin/bash
# PW5 – 5: read a value and say whether it is a number.
# Try: echo 42 | ./isnumber.sh     echo 4x | ./isnumber.sh
read -rp "Value: " v
if [[ $v =~ ^[0-9]+$ ]]; then
    echo "$v is a number"
else
    echo "$v is not a number"
fi
