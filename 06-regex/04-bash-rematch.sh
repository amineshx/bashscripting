#!/bin/bash
# =============================================================================
# 04-bash-rematch.sh  —  Slide 42: capturing parts with BASH_REMATCH
# =============================================================================
#
#   BASH_REMATCH[0]        the whole match
#   BASH_REMATCH[1], [2]…  each ( ) group, counted by its OPENING parenthesis
#
#  Every new =~ REPLACES the array, and a failed match EMPTIES it.
#  => copy what you need right away:  year=${BASH_REMATCH[1]}
# =============================================================================

date="2026-12-21"
re='^([0-9]{4})-([0-9]{2})-([0-9]{2})$'

if [[ $date =~ $re ]]; then
    echo "Whole: ${BASH_REMATCH[0]}"
    echo "Year:  ${BASH_REMATCH[1]}"
    echo "Month: ${BASH_REMATCH[2]}"
    echo "Day:   ${BASH_REMATCH[3]}"
    year=${BASH_REMATCH[1]}      # copy now
fi

email="amine.shx@example.dz"
re='^([^@]+)@([^.]+)\.([a-z]{2,})$'
[[ $email =~ $re ]] &&
  echo "${BASH_REMATCH[1]} at ${BASH_REMATCH[2]}"

echo "--- a failed match empties it"
[[ nothing =~ ^[0-9]+$ ]]
echo "count after failed match: ${#BASH_REMATCH[@]}"      # 0
echo "but our copy is safe: year=$year"

echo "--- nested groups: counted by opening ("
re='^((a)(b))c$'
[[ abc =~ $re ]] && declare -p BASH_REMATCH
# [0]=abc  [1]=ab  [2]=a  [3]=b
