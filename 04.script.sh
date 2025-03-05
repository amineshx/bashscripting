#!/usr/bin/bash

a=$1
b=$2

if [ $a == $b ]; then 
echo "they are equal"
else
echo "no"
fi

if [ $a == $b ] || [ $a <= $b ]; then 
echo "they are equal"
else
echo "no"
fi
