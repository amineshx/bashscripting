#!/bin/bash
# PW4 – 4: save stdout and stderr in 2 files, then both in one file.
dir=$(mktemp -d)                 # throw-away folder
cd "$dir" || exit 1
echo "Working in $PWD"

ls /etc/hostname /nope > out.txt 2> err.txt      # separate files
ls /etc/hostname /nope > both.txt 2>&1           # one file
ls /etc/hostname /nope 2>&1 > wrong.txt          # error leaks to screen!

for f in out.txt err.txt both.txt wrong.txt; do
    echo "--- $f"; cat "$f"
done

# WHY "2>&1 > f" FAILS (redirections are read left to right):
#   fd table at start:   1 -> screen   2 -> screen
#   2>&1               : 2 -> (where 1 is now) = screen   (nothing changes)
#   > f                : 1 -> f
#   result             : 1 -> f        2 -> screen   => error not saved.
# With "> f 2>&1":
#   > f                : 1 -> f
#   2>&1               : 2 -> (where 1 is now) = f
#   result             : 1 -> f        2 -> f        => both saved.

cd / && rm -r "$dir"            # clean up the temp folder
