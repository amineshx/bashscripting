#!/bin/bash
# =============================================================================
# 05-file-string-tests.sh  —  Slide 37: file tests and string tests
# =============================================================================
#
#  FILE TESTS (true if the file...)          STRING TESTS (true if...)
#   -e f   exists (any type)                  -z "$s"        is empty
#   -f f   is a regular file                  -n "$s"        is not empty
#   -d f   is a directory                     "$a" == "$b"   equal  (!= not)
#   -r -w -x  readable/writable/executable    -v name        variable is SET
#   -s f   exists and is not empty                           (even if empty)
#   -L f   is a symbolic link                 $f == *.gz     pattern (glob)
#   a -nt b   a is newer than b               $x =~ ^[0-9]+$ regex (06-regex)
#
#  == in [[ ]]: QUOTE the right side for an exact string, leave it UNQUOTED
#  for a pattern.
#  -f before reading a file, -d before cd, -x before running, -s before
#  trusting a file's content.
# =============================================================================

check() {   # print the test and its result  (functions: 08-functions)
    if eval "[[ $1 ]]"; then echo "true : $1"; else echo "false: $1"; fi
}

echo "=== files"
tmp=$(mktemp -d)
touch "$tmp/empty"
echo data > "$tmp/full"
ln -s "$tmp/full" "$tmp/link"

check "-e /etc/passwd"
check "-f /etc"
check "-d /etc"
check "-r /etc/shadow"         # false unless root
check "-s $tmp/empty"
check "-s $tmp/full"
check "-L $tmp/link"
check "-f $tmp/link"           # -f follows the link -> true
sleep 1; touch "$tmp/new"
check "$tmp/new -nt $tmp/full"

echo "=== strings"
empty=""
word="backup.tar.gz"
check '-z "$empty"'
check '-n "$word"'
check '-v empty'               # set, even though empty
check '-v never_set'
check '$word == *.tar.gz'      # pattern -> true
check '$word == "*.tar.gz"'    # quoted -> exact text -> false
check '$word =~ ^[a-z.]+$'

rm -rf "$tmp"
