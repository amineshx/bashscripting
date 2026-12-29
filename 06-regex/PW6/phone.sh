#!/bin/bash
# PW6 – 2: ask until a valid Algerian mobile, then print it as 0555 12 34 56.
# Try: printf '123\n0812345678\n0555123456\n' | ./phone.sh
re='^(0[567][0-9]{2})([0-9]{2})([0-9]{2})([0-9]{2})$'
phone=""
until [[ $phone =~ $re ]]; do
    read -rp "Mobile number: " phone || exit 1   # stop on end of input
done
echo "Saved: ${BASH_REMATCH[1]} ${BASH_REMATCH[2]} ${BASH_REMATCH[3]} ${BASH_REMATCH[4]}"
