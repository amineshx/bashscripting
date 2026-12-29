#!/bin/bash
# PW8 – 5: PW7 table.sh rewritten with functions, main, and main "$@".
usage() {
    echo "Usage: $(basename "$0") N [MAX]" >&2
    exit 1
}

print_table() {
    local n=$1 max=$2 i
    for (( i = 1; i <= max; i++ )); do
        printf '%2d x %2d = %3d\n' "$n" "$i" $(( n * i ))
    done
}

main() {
    [[ ${1:-} =~ ^[0-9]+$ ]] || usage
    local n=$1
    local max=${2:-10}
    print_table "$n" "$max"
}

main "$@"
