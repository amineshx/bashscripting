#!/bin/bash
# =============================================================================
# 06-numbers-combine.sh  —  Slide 38: comparing numbers, combining tests
# =============================================================================
#
#   IN [[ ]]     IN (( ))     MEANING
#   -eq -ne      == !=        equal / not equal
#   -lt -le      <  <=        less (or equal)
#   -gt -ge      >  >=        greater (or equal)
#
#  (( )) is arithmetic: no $ needed, real math symbols. PREFER IT for numbers.
#  Combine: && (and), || (or), ! (not), inside [[ ]] or (( )).
#
#  TRAP: < and > inside [[ ]] compare TEXT (dictionary order):
#        [[ 10 < 9 ]] is TRUE because "1" sorts before "9".
#  Bash only knows WHOLE numbers: [[ 1.5 -gt 1 ]] is an error.
#  For decimals use bc or awk.
# =============================================================================

count=12
[[ $count -gt 10 ]] && echo "big ([[ -gt ]])"
(( count > 10 ))    && echo "big (( > ))"

age=30
[[ $age -ge 18 && $age -lt 65 ]] && echo "working age"
(( age >= 18 && age < 65 ))      && echo "working age (( ))"
[[ ! -d /nope ]]                 && echo "/nope is not a directory"

echo "--- the text trap"
[[ 10 < 9 ]] && echo "[[ 10 < 9 ]]  -> true?!  (text order)"
(( 10 < 9 )) || echo "(( 10 < 9 ))  -> false   (numbers)"

echo "--- decimals"
[[ 1.5 -gt 1 ]] 2>&1 || echo "^ bash cannot compare 1.5"
if awk 'BEGIN { exit !(1.5 > 1) }'; then echo "awk: 1.5 > 1"; fi
echo "bc: 1.5 > 1 -> $(echo '1.5 > 1' | bc 2>/dev/null || echo 'bc not installed')"
