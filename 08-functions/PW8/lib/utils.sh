#!/bin/bash
# PW8 – 4: shared library. Load with:  source "$(dirname "$0")/lib/utils.sh"
add()     { echo $(( $1 + $2 )); }
is_even() { (( $1 % 2 == 0 )); }
is_number() { [[ $1 =~ ^-?[0-9]+$ ]]; }
die()     { echo "Error: $*" >&2; exit 1; }
