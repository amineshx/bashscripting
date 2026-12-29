#!/bin/bash
# =============================================================================
# 06-pipe-trap-break-continue.sh  —  Slide 54: pipe trap, break and continue
# =============================================================================
#
#  cmd | while read ...   : EACH part of a pipeline runs in a separate copy
#  of the shell (a subshell). Variables changed inside the loop are LOST.
#  Fix: feed the loop with process substitution:  done < <(cmd)
#
#   continue     skip to the next pass
#   break        end the loop
#   break 2      leave two nested loops
# =============================================================================

count=0
getent passwd |
  while IFS=: read -r _ _ _ _ _ _ sh; do
    [[ $sh == /bin/bash ]] && count=$((count+1))
  done
echo "With a pipe: $count   # 0 !"

count=0
while IFS=: read -r _ _ _ _ _ _ sh; do
    [[ $sh == /bin/bash ]] && count=$((count+1))
done < <(getent passwd)
echo "With < <( ): $count"

echo "--- continue and break"
for i in {1..10}; do
    (( i == 3 )) && continue
    (( i == 6 )) && break
    echo "Number $i"
done

echo "--- break 2"
for row in A B C; do
    for col in 1 2 3; do
        [[ $row$col == B2 ]] && break 2
        echo "$row$col"
    done
done
echo "stopped at B2"
