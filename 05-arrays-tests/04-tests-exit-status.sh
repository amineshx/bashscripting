#!/bin/bash
# =============================================================================
# 04-tests-exit-status.sh  —  Slide 36: [[ ]], [ ] and exit status
# =============================================================================
#
#  A test is a COMMAND. Like every command it sets an exit status:
#     0          = true / success
#     1..255     = false / failure
#  $? holds the status of the LAST command (read it right away).
#
#   [[ ... ]]   Bash keyword. No word splitting, no globbing on variables,
#               supports ==  =~  &&  ||  < >. USE IT in Bash scripts.
#   [ ... ]     = the "test" command, POSIX. Variables are split: quote them!
#               USE it only in scripts that must run with sh (#!/bin/sh).
#
#  SPACES ARE REQUIRED:  [[ $a == b ]]   not   [[$a == b]]
#  (bash would look for a command called "[[Amine").
# =============================================================================

[[ 5 -gt 3 ]];  echo "5 > 3  -> $?"      # 0
[[ 5 -gt 10 ]]; echo "5 > 10 -> $?"      # 1

name="Amine Shx"

echo "--- wrong: [ ] splits the variable"
[ $name = "Amine Shx" ] 2>&1 || true     # bash: [: too many arguments
# it became:  [ Amine Shx = "Amine Shx" ]   -> 4 words, test is lost

echo "--- right"
[ "$name" = "Amine Shx" ] && echo "Hi (quoted [ ])"
[[ $name == "Amine Shx" ]] && echo "Hi ([[ ]], no quotes needed on the left)"

echo "--- wrong: no spaces"
eval '[[$name == "Amine Shx"]]' 2>&1 || true    # [[Amine: command not found

echo "--- \$? changes after EVERY command"
[[ 1 -eq 2 ]]
echo "status: $?"          # 1
echo "status: $?"          # 0 <- the status of the previous echo!

# Save it if you need it twice:
[[ -d /etc ]]; st=$?
echo "Saved status: $st"
