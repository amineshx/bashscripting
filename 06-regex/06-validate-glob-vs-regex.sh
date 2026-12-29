#!/bin/bash
# =============================================================================
# 06-validate-glob-vs-regex.sh  —  Slides 44–45: validation, nocasematch, glob vs regex
# =============================================================================
#
#  Patterns to reuse:
#   ^-?[0-9]+$                    whole number     -42, 42   · 4.2
#   ^[0-9]+(\.[0-9]+)?$           decimal          3.14, 42  · .5
#   ^0[567][0-9]{8}$              Algerian mobile  0551234567 · 0812345678
#   ^[a-z_][a-z0-9_-]{2,15}$      Linux user name  amine_shx · 9amine
#   ^[0-9]{4}-[0-9]{2}-[0-9]{2}$  date YYYY-MM-DD  2026-12-21
#   ^([0-9]{1,3}\.){3}[0-9]{1,3}$ IPv4 SHAPE       also accepts 999.1.1.1!
#   ^[^@[:space:]]+@[^@[:space:]]+\.[a-z]{2,}$   simple email
#
#  A regex checks the SHAPE, not the MEANING: 2026-13-45 passes the date
#  regex. Check ranges after with (( )).
#
#  shopt -s nocasematch   ignore case in ==, =~ and case. Turn it back off
#                         with shopt -u nocasematch.
#
#  MEANING        GLOB     REGEX
#  any text       *        .*
#  one char       ?        .
#  one of a,b,c   [abc]    [abc]
#  ends with .txt *.txt    \.txt$
#  starts with a  a*       ^a
#  only digits    —        ^[0-9]+$
#  Globs: file names, ==, case, ${v#…}.   Regex: =~, grep -E, sed -E.
# =============================================================================

declare -A rx=(
    [whole]='^-?[0-9]+$'
    [decimal]='^[0-9]+(\.[0-9]+)?$'
    [mobile]='^0[567][0-9]{8}$'
    [user]='^[a-z_][a-z0-9_-]{2,15}$'
    [date]='^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
    [ipv4]='^([0-9]{1,3}\.){3}[0-9]{1,3}$'
    [email]='^[^@[:space:]]+@[^@[:space:]]+\.[a-z]{2,}$'
)
check() {   # check KIND VALUE...
    local kind=$1 v; shift
    for v in "$@"; do
        if [[ $v =~ ${rx[$kind]} ]]; then echo "  $kind  ok   $v"; else echo "  $kind  NO   $v"; fi
    done
}
check whole   -42 42 4.2
check decimal 3.14 42 .5
check mobile  0551234567 0812345678
check user    amine_shx 9amine
check date    2026-12-21 2026-13-45      # shape ok, meaning wrong
check ipv4    192.168.1.20 999.1.1.1     # shape ok, meaning wrong
check email   amine.shx@example.dz amine@dz

echo "--- check the meaning after the shape"
d=2026-13-45
if [[ $d =~ ^([0-9]{4})-([0-9]{2})-([0-9]{2})$ ]]; then
    m=$((10#${BASH_REMATCH[2]}))     # 10# : "08" is not octal
    (( m >= 1 && m <= 12 )) || echo "  $d: month $m is out of range"
fi

echo "--- nocasematch"
shopt -s nocasematch
[[ AMINE =~ ^amine$ ]] && echo "  AMINE =~ ^amine$ : match"
shopt -u nocasematch
[[ AMINE =~ ^amine$ ]] || echo "  after shopt -u: no match"

echo "--- glob vs regex on the same name"
f="report.txt"
[[ $f == *.txt ]]  && echo "  glob  *.txt  matches $f"
[[ $f =~ \.txt$ ]] && echo "  regex \.txt\$ matches $f"
[[ $f =~ *.txt ]]  2>/dev/null; echo "  regex *.txt is INVALID here (status $?)"
