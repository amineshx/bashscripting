#!/bin/bash
# =============================================================================
# password-gen.sh — generate random passwords
# =============================================================================
#
# USAGE
#   ./password-gen.sh [-l LENGTH] [-n COUNT] [-s]
#
#   -l LENGTH   characters per password   (default 16, minimum 8)
#   -n COUNT    how many passwords        (default 1)
#   -s          add symbols  !@#%^&*_-+=
#
# EXAMPLES
#   ./password-gen.sh
#   ./password-gen.sh -l 24 -n 5 -s
#
# CONCEPTS USED
#   getopts (09) · validate numbers with =~ (06) · functions + local (08)
#   C-style for loop (07) · ${s:pos:1} substring, ${#s} length (03)
#   /dev/urandom + od for strong random numbers (RANDOM is NOT safe for
#   passwords: it is predictable)
# =============================================================================
set -euo pipefail

length=16
count=1
chars='ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789'   # no O0 I1l
symbols='!@#%^&*_-+='

usage() {
    echo "Usage: $(basename "$0") [-l LENGTH] [-n COUNT] [-s]" >&2
    exit 1
}

random_index() {                 # random_index MAX -> 0..MAX-1 (from the kernel)
    local n
    n=$(od -An -N4 -tu4 /dev/urandom)
    echo $(( ${n// /} % $1 ))
}

make_password() {                # make_password LENGTH ALPHABET
    local len=$1 alphabet=$2 pw="" i
    for (( i = 0; i < len; i++ )); do
        pw+=${alphabet:$(random_index ${#alphabet}):1}
    done
    echo "$pw"
}

while getopts ":l:n:sh" opt; do
    case $opt in
        l) length=$OPTARG ;;
        n) count=$OPTARG ;;
        s) chars+=$symbols ;;
        *) usage ;;
    esac
done
shift $((OPTIND - 1))

[[ $length =~ ^[0-9]+$ ]] && (( length >= 8 )) || { echo "-l must be a number >= 8" >&2; exit 1; }
[[ $count  =~ ^[0-9]+$ ]] && (( count >= 1 ))  || { echo "-n must be a number >= 1" >&2; exit 1; }

for (( k = 0; k < count; k++ )); do
    make_password "$length" "$chars"
done
