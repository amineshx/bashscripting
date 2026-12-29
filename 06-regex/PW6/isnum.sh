#!/bin/bash
# PW6 – 1: is $1 a whole number, a decimal number, or not a number?
if [[ $# -ne 1 ]]; then echo "Usage: $(basename "$0") VALUE" >&2; exit 1; fi
v=$1
if [[ $v =~ ^-?[0-9]+$ ]]; then
    echo "$v is a whole number"
elif [[ $v =~ ^-?[0-9]+\.[0-9]+$ ]]; then
    echo "$v is a decimal number"
else
    echo "$v is not a number"
fi
