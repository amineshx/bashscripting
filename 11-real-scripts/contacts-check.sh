#!/bin/bash
# =============================================================================
# contacts-check.sh — check a CSV list of contacts: name,email,phone
# =============================================================================
#
# USAGE
#   ./contacts-check.sh [FILE.csv]     no file = a built-in sample
#
#   Checks every line: name not empty, email shape, Algerian mobile
#   (05/06/07 + 8 digits; spaces, dots and +213 are accepted).
#   Prints the clean list, then the errors with line numbers.
#   Exit status: 0 = all valid, 1 = bad usage, 2 = some lines are invalid.
#
# EXAMPLES
#   ./contacts-check.sh
#   ./contacts-check.sh contacts.csv > clean.csv      (errors go to stderr)
#
# CONCEPTS USED
#   while IFS=, read -r (07) · regex validation patterns (06)
#   ${s// /} cleanup, ${s#+213} prefix, ${s^} capitalize (03)
#   arrays to collect errors (05) · stdout for data, stderr for errors (04)
# =============================================================================
set -euo pipefail

email_re='^[^@[:space:]]+@[^@[:space:]]+\.[a-z]{2,}$'
phone_re='^0[567][0-9]{8}$'

sample() {
    cat <<'CSV'
name,email,phone
amine shx,amine.shx@example.dz,0551234567
sara,Sara@Mail.com,+213 661 22 33 44
,nobody@example.dz,0771234567
karim,karim@dz,0551234567
lina,lina@example.dz,0812345678
yacine,yacine@example.org,07.71.12.34.56
CSV
}

check() {
    local name email phone n=0 valid=0
    local errors=()
    read -r _header                                   # skip the first line
    echo "name,email,phone"
    while IFS=, read -r name email phone; do
        n=$((n + 1))
        local line=$((n + 1))                         # + header line
        email=${email,,}                              # emails: lowercase
        phone=${phone//[ .-]/}                        # drop spaces . -
        [[ $phone == +213* ]] && phone="0${phone#+213}"
        if [[ -z $name ]]; then
            errors+=("line $line: empty name")
        elif [[ ! $email =~ $email_re ]]; then
            errors+=("line $line: bad email '$email'")
        elif [[ ! $phone =~ $phone_re ]]; then
            errors+=("line $line: bad phone '$phone'")
        else
            valid=$((valid + 1))
            echo "${name^},$email,$phone"             # capitalized name
        fi
    done
    {
        echo "--- $valid of $n contact(s) valid"
        (( ${#errors[@]} == 0 )) || printf '  %s\n' "${errors[@]}"
    } >&2
    (( ${#errors[@]} == 0 )) || return 2
}

if (( $# == 0 )); then
    check < <(sample)
elif [[ -r $1 ]]; then
    check < "$1"
else
    echo "Usage: $(basename "$0") [FILE.csv]" >&2
    exit 1
fi
