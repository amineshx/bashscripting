#!/bin/bash
# PW5 – 6: [[ 10 < 9 ]] is true, (( 10 < 9 )) is false.
[[ 10 < 9 ]] && echo "[[ 10 < 9 ]] is true"
(( 10 < 9 )) || echo "(( 10 < 9 )) is false"
# WHY: inside [[ ]], < compares STRINGS character by character:
#      "1" comes before "9", so "10" < "9" as text.
#      (( )) is arithmetic: 10 is bigger than 9.
#  For numbers use (( a < b )) or [[ $a -lt $b ]].
