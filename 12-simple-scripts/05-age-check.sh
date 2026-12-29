#!/bin/bash
# Child, adult or senior?
read -rp "How old are you? " age
if (( age < 18 )); then
    echo "You are a child"
elif (( age < 65 )); then
    echo "You are an adult"
else
    echo "You are a senior"
fi
