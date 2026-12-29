#!/bin/bash
# PW6 – bonus: yes/no prompt in any case with nocasematch.
# Try: echo YeS | ./yesno.sh     echo nO | ./yesno.sh
shopt -s nocasematch
read -rp "Continue? [y/n] " ans
if [[ $ans =~ ^(y|yes)$ ]]; then
    echo "OK, continuing"
elif [[ $ans =~ ^(n|no)$ ]]; then
    echo "Stopped"
else
    echo "Please answer y or n" >&2; exit 2
fi
shopt -u nocasematch
