#!/bin/bash
# Multiplication table of a number.
read -rp "Which table? " n
for i in {1..10}; do
    echo "$n x $i = $((n * i))"
done
