#!/bin/bash
# =============================================================================
# 06-redirection.sh  —  Slide 29: redirecting input and output
# =============================================================================
#
#   cmd > file          stdout to file. REPLACES the file (empties it first!)
#   cmd >> file         stdout APPENDED to file              USE: logs
#   cmd 2> err.txt      stderr to a file
#   cmd > all.txt 2>&1  BOTH streams into one file           (portable form)
#   cmd &> all.txt      same thing, bash-only short form     (&>> to append)
#   cmd 2> /dev/null    throw errors away                    USE: expected noise
#   cmd < file          stdin read FROM a file
#
#  ORDER MATTERS: bash applies redirections LEFT TO RIGHT.
#   "2>&1" means "stderr goes where stdout goes RIGHT NOW" (a copy, not a link).
#
#     cmd > all.txt 2>&1   1) stdout -> all.txt   2) stderr -> (stdout=all.txt)  OK
#     cmd 2>&1 > out.txt   1) stderr -> (stdout=screen)  2) stdout -> out.txt
#                          => the error still goes to the SCREEN.            WRONG
#
#  ">" empties the file BEFORE the command runs:
#     sort file > file   -> file is emptied first, sort reads nothing -> data LOST
#
#  Exit code tip:   id sam &> /dev/null; echo "$?"   -> 1 if no user "sam"
#  "Silently test if something works" = redirect everything + check $?.
# =============================================================================

dir=$(mktemp -d)               # work in a temp folder
cd "$dir" || exit 1

echo "=== > replaces, >> appends ==="
echo "line 1" >  notes.txt
echo "line 2" >  notes.txt     # replaced!
echo "line 3" >> notes.txt     # appended
cat notes.txt                  # line 2 / line 3

echo "=== stdout and stderr in 2 files ==="
ls /etc/hostname /nope > out.txt 2> err.txt
echo "out.txt: $(cat out.txt)"
echo "err.txt: $(cat err.txt)"

echo "=== both in one file (right order) ==="
ls /etc/hostname /nope > all.txt 2>&1
cat all.txt

echo "=== &> short form ==="
ls /etc/hostname /nope &> all2.txt
cat all2.txt

echo "=== WRONG order: the error escapes to the screen ==="
ls /etc/hostname /nope 2>&1 > only-out.txt
echo "only-out.txt contains: $(cat only-out.txt)"

echo "=== < reads stdin from a file ==="
printf 'banana\napple\ncherry\n' > fruits.txt
sort < fruits.txt
wc -l < fruits.txt             # with < , wc doesn't print the file name

echo "=== the > trap: reading and writing the same file ==="
sort fruits.txt > fruits.txt
echo "fruits.txt now has $(wc -l < fruits.txt) lines  <- emptied!"

echo "=== silent test + exit code ==="
id root &> /dev/null; echo "id root   -> \$? = $?"   # 0 = exists
id nosuchuser_xyz &> /dev/null; echo "id nosuch -> \$? = $?"   # 1 = doesn't

cd / && rm -r "$dir"
