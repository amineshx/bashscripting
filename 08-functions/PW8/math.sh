#!/bin/bash
# PW8 – 1: add, sub, mul print their result; use them with $( ).
add() { echo $(( $1 + $2 )); }
sub() { echo $(( $1 - $2 )); }
mul() { echo $(( $1 * $2 )); }

a=7 b=3
echo "$a + $b = $(add "$a" "$b")"
echo "$a - $b = $(sub "$a" "$b")"
echo "$a * $b = $(mul "$a" "$b")"
echo "(a+b)*(a-b) = $(mul "$(add "$a" "$b")" "$(sub "$a" "$b")")"
