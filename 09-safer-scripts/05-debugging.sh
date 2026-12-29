#!/bin/bash
# =============================================================================
# 05-debugging.sh  —  Slide 65: seeing what Bash really runs
# =============================================================================
#
#   bash -x script.sh    trace: print every command AFTER expansion
#                        +  = a traced command    ++ = inside $( )
#                        The trace goes to STDERR.
#   set -x … set +x      trace only one part of a long script
#   PS4='+ ${BASH_SOURCE}:${LINENO}: '   add file and line to each trace line
#   bash -n script.sh    check the SYNTAX without running anything
#
#  USE -x when "the variable must be right but the result is wrong".
#  USE -n before running a script you just edited (missing fi / done / quote).
# =============================================================================

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT

cat > "$dir/greet.sh" <<'EOF'
name=$1
hour=$(date +%H)
if [[ $hour -lt 12 ]]; then greeting="Good morning"; else greeting=Hello; fi
echo "$greeting, $name"
EOF

echo "=== bash -x greet.sh Amine"
bash -x "$dir/greet.sh" Amine

echo "=== with a custom PS4 (file:line)"
PS4='+ ${BASH_SOURCE##*/}:${LINENO}: ' bash -x "$dir/greet.sh" Amine

echo "=== set -x only around one part"
set -x
total=$(( 6 * 7 ))
set +x
echo "total=$total (the line above was not traced)"

echo "=== bash -n on a script with a missing done"
cat > "$dir/broken.sh" <<'EOF'
#!/bin/bash

for f in a b c; do
    echo "$f"

EOF
bash -n "$dir/broken.sh" && echo "syntax ok" || echo "^ found it without running the script"
