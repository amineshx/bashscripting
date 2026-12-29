#!/bin/bash
# =============================================================================
# 02-local.sh  —  Slide 57: use local, or functions overwrite your variables
# =============================================================================
#
#  Every variable in bash is GLOBAL by default, even when set inside a
#  function. A function using i will change the caller's i.
#
#   local var          the variable exists only while the function runs
#   local var=value    same, with a value
#
#  RULE: declare EVERY variable of a function with local (loop counters too).
# =============================================================================

echo "=== wrong: i is shared"
print_line_bad() {
    for (( i = 0; i < 10; i++ )); do
        printf '-'
    done
    printf '\n'
}
for (( i = 1; i <= 3; i++ )); do
    echo "Row $i"
    print_line_bad       # sets i to 10 -> the outer loop stops after row 1
done

echo "=== right: local i"
print_line() {
    local i
    for (( i = 0; i < 10; i++ )); do
        printf '-'
    done
    printf '\n'
}
for (( i = 1; i <= 3; i++ )); do
    echo "Row $i"
    print_line
done

echo "=== local hides, then restores"
name="global"
show() {
    local name="inside"
    echo "in function: $name"
}
show
echo "after call:  $name"      # global
