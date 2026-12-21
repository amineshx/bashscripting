#!/bin/bash
# =============================================================================
# 02-prefix-suffix.sh  —  Slide 18: cutting with #, ##, %, %%
# =============================================================================
#
#   ${var#pattern}    remove the SHORTEST match from the START
#   ${var##pattern}   remove the LONGEST  match from the START
#   ${var%pattern}    remove the SHORTEST match from the END
#   ${var%%pattern}   remove the LONGEST  match from the END
#
#  The pattern is a GLOB (like file names):  *  = any text,  ? = one char,
#  [abc] = one of a/b/c.   It is NOT a regex.
#
#  Memory trick:  #  is written BEFORE a number (#1)  -> start
#                 %  is written AFTER  a number (50%) -> end
#  One sign = shortest, two signs = longest ("greedy").
#
#  WHEN TO USE WHICH?
#   ${p##*/}  file name       (= basename, but no extra program started)
#   ${p%/*}   folder          (= dirname)
#   ${f%.*}   drop LAST extension    report.final.tar.gz -> report.final.tar
#   ${f%%.*}  drop ALL extensions    -> report
#   ${f##*.}  keep LAST extension    -> gz
#   ${f#*.}   everything after FIRST dot -> final.tar.gz
#  Inside loops over thousands of files, ${..} is MUCH faster than calling
#  basename/dirname each time (each call starts a new process).
#  Use basename/dirname when the path may end with "/" or be just "file"
#  without a folder: they handle these edge cases, ${p%/*} does not.
# =============================================================================

path="/home/amine/projects/report.final.tar.gz"

echo "${path#*/}"     # home/amine/projects/report.final.tar.gz  (shortest "*/" = just "/")
echo "${path##*/}"    # report.final.tar.gz                       (longest "*/" = whole folder)
echo "${path%/*}"     # /home/amine/projects                      (shortest "/*" from end)
echo "${path%%/*}"    # (empty!) longest "/*" from the end = the whole string

file="report.final.tar.gz"
echo "${file%.*}"     # report.final.tar
echo "${file%%.*}"    # report
echo "${file#*.}"     # final.tar.gz
echo "${file##*.}"    # gz

echo "--- compare with basename/dirname ---"
echo "basename: $(basename "$path")"
echo "dirname : $(dirname "$path")"

echo "--- an edge case where they differ ---"
p="file.txt"                       # no folder at all
echo "\${p%/*} = ${p%/*}"          # file.txt  (no / to remove -> unchanged)
echo "dirname  = $(dirname "$p")"  # .         (correct answer)

echo "--- pattern not found = nothing removed ---"
echo "${file#xyz}"                 # report.final.tar.gz

echo "--- other patterns ---"
url="https://example.com/page"
echo "${url#*://}"                 # example.com/page   (drop the protocol)
version="v2.14.3"
echo "${version#v}"                # 2.14.3
echo "major=${version%%.*}"        # v2
