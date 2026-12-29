#!/bin/bash
# Read two numbers and print their sum.
read -rp "First number: " a
read -rp "Second number: " b
sum=$((a + b))
echo "$a + $b = $sum"
