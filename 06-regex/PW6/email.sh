#!/bin/bash
# PW6 – 4: validate an email, print the user and the domain separately.
# Try: ./email.sh amine.shx@example.dz    ./email.sh amine@dz
re='^([^@[:space:]]+)@([^@[:space:]]+\.[a-z]{2,})$'
if [[ ${1:-} =~ $re ]]; then
    echo "User:   ${BASH_REMATCH[1]}"
    echo "Domain: ${BASH_REMATCH[2]}"
else
    echo "Invalid email: ${1:-<empty>}" >&2; exit 1
fi
