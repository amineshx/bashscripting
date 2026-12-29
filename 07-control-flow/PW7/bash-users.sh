#!/bin/bash
# PW7 – 7: count users whose shell is /bin/bash: the pipe bug, then the fix.
count=0
getent passwd | while IFS=: read -r _ _ _ _ _ _ sh; do
    [[ $sh == /bin/bash ]] && count=$((count + 1))
done
echo "Pipe:   $count  (bug: the loop ran in a subshell, its count is lost)"

count=0
while IFS=: read -r _ _ _ _ _ _ sh; do
    [[ $sh == /bin/bash ]] && count=$((count + 1))
done < <(getent passwd)
echo "Fixed:  $count"
echo "Check:  $(getent passwd | grep -c ':/bin/bash$')"
