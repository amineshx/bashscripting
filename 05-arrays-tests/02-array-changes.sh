#!/bin/bash
# =============================================================================
# 02-array-changes.sh  —  Slide 34: changing and walking through arrays
# =============================================================================
#
#   a+=("cache1")            add to the end. The ( ) are REQUIRED:
#                            a+="x" appends TEXT to element 0!
#   "${a[@]:1:2}"            slice: 2 elements starting at index 1
#   unset 'a[1]'             remove one element. Quote it ('a[1]' could
#                            match a file named a1 as a glob). Leaves a GAP.
#   "${!a[@]}"               the indexes in use, e.g. 0 2 3
#   mapfile -t a < file      one line of the file per element (-t drops \n)
#   mapfile -t a < <(cmd)    one line of command output per element
#
#  Loop over VALUES:   for x in "${a[@]}"
#  Loop over INDEXES:  for i in "${!a[@]}"   (correct even with gaps)
#  DON'T loop with for ((i=0; i<${#a[@]}; i++)) after an unset: gaps break it.
# =============================================================================

servers=("web1" "web2" "db1")

servers+=("cache1")
echo "After +=   : ${servers[*]}"          # web1 web2 db1 cache1
echo "Slice 1:2  : ${servers[*]:1:2}"      # web2 db1

unset 'servers[1]'
echo "After unset: ${servers[*]}"          # web1 db1 cache1
echo "Indexes    : ${!servers[*]}"         # 0 2 3   <- the gap
echo "Count      : ${#servers[@]}"         # 3

echo "--- loop over values"
for server in "${servers[@]}"; do
    echo "Checking $server"
done

echo "--- loop over indexes"
for i in "${!servers[@]}"; do
    echo "Server $i: ${servers[i]}"        # inside [ ], no $ needed
done

echo "--- mapfile from a file and from a command"
tmp=$(mktemp)
printf '%s\n' alpha "beta gamma" delta > "$tmp"
mapfile -t lines < "$tmp"
echo "${#lines[@]} lines, second = [${lines[1]}]"   # 3 lines, [beta gamma]

mapfile -t shells < <(cut -d: -f7 /etc/passwd | sort -u)
echo "Different login shells: ${#shells[@]}"
rm -f "$tmp"

# Re-pack an array (remove the gaps):  a=("${a[@]}")
servers=("${servers[@]}")
echo "Re-packed indexes: ${!servers[*]}"   # 0 1 2
