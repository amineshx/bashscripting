#!/bin/bash
# PW6 – 3: YYYY-MM-DD -> DD/MM/YYYY, reject a month above 12.
# Try: ./date.sh 2026-12-21    ./date.sh 2026-13-01    ./date.sh hello
re='^([0-9]{4})-([0-9]{2})-([0-9]{2})$'
if [[ ! ${1:-} =~ $re ]]; then
    echo "Not a YYYY-MM-DD date: ${1:-<empty>}" >&2; exit 1
fi
y=${BASH_REMATCH[1]} m=${BASH_REMATCH[2]} d=${BASH_REMATCH[3]}
if (( 10#$m < 1 || 10#$m > 12 )); then     # 10# so 08/09 are not octal
    echo "Invalid month: $m" >&2; exit 1
fi
echo "$d/$m/$y"
