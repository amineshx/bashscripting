#!/bin/bash
# =============================================================================
# 05-while-until-read.sh  —  Slide 53: while, until, and reading files
# =============================================================================
#
#   while COND; do ...; done      runs WHILE the condition is true
#   until COND; do ...; done      runs UNTIL it becomes true (= while ! COND)
#
#   while IFS= read -r line; do ...; done < file
#        The standard way to read a file line by line.
#        IFS=  keeps leading/trailing spaces    -r  keeps backslashes
#
#  Forget to change the condition inside the loop and it never ends: Ctrl+C.
#  A last line WITHOUT a final newline is skipped by read; add
#  || [[ -n $line ]] to keep it.
# =============================================================================

counter=1
while [[ $counter -le 3 ]]
do
  echo "$counter"
  counter=$((counter+1))
done

echo "--- until (a file appears after 2 s)"
flag=$(mktemp -u)                       # a name only, no file yet
( sleep 2; touch "$flag" ) &            # something else creates it
until [[ -f $flag ]]
do
  echo "Waiting..."
  sleep 1
done
echo "Ready"
rm -f "$flag"

echo "--- line by line"
servers=$(mktemp)
printf '%s\n' "web1" "  db1 (indented)" 'C:\path' > "$servers"
printf 'last-no-newline' >> "$servers"

while IFS= read -r s || [[ -n $s ]]
do
  echo "Server: [$s]"
done < "$servers"

echo "--- without IFS= and -r (spaces and backslash lost)"
while read s; do echo "Server: [$s]"; done < "$servers"

echo "--- split fields while reading"
while IFS=: read -r name _ uid _; do
    (( uid == 0 )) && echo "$name has uid 0"
done < /etc/passwd
rm -f "$servers"
