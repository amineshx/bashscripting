#!/bin/bash
# PW2 – bonus: read a birth year, print the age.
read -rp "Birth year: " year
current=$(date +%Y)              # command substitution: the current year
age=$(( current - year ))        # integer arithmetic
echo "You are (or will be) $age this year."
