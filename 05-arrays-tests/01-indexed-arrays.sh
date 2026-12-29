#!/bin/bash
# =============================================================================
# 01-indexed-arrays.sh  —  Slide 33: arrays, many values under one name
# =============================================================================
#
#   arr=("a" "b" "c")     create (no spaces around =, elements separated by spaces)
#   "${arr[0]}"           first element: indexes start at 0
#   "${arr[-1]}"          last element (Bash 4.3+)
#   "${arr[@]}"           ALL elements, each one stays a separate word
#   "${#arr[@]}"          number of elements
#   "${#arr[0]}"          length of the FIRST ELEMENT (not of the array!)
#
#  The braces are REQUIRED: "$arr[1]" means "$arr" (= element 0) then the
#  text "[1]".
#
#  USE an array whenever you have a LIST (hosts, files, options).
#  DON'T store a list in one string "a b c": names with spaces break it.
# =============================================================================

servers=("web1" "web2" "db1")

echo "${servers[0]}"        # web1
echo "${servers[-1]}"       # db1
echo "${servers[@]}"        # web1 web2 db1
echo "${#servers[@]}"       # 3

echo "--- wrong: no braces"
echo "$servers[1]"          # web1[1]   <- $servers = ${servers[0]}, then "[1]"

echo "--- why \"\${a[@]}\" must be quoted"
files=("notes.txt" "annual report.pdf")
echo "Quoted:"
printf '  [%s]\n' "${files[@]}"     # 2 items
echo "Unquoted:"
printf '  [%s]\n' ${files[@]}       # 3 items: "annual" and "report.pdf" split!

# "${a[*]}" joins all elements into ONE word (with the first char of IFS).
# Use it only to PRINT a list, never to pass it on.
echo "Joined: ${servers[*]}"
