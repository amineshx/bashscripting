#!/bin/bash
# =============================================================================
# 01-variables.sh  —  Slide 9: assign a variable, then read it with $
# =============================================================================
#
#   name="Amine"      -> ASSIGN   (no $, NO SPACES around =)
#   echo "$name"      -> READ     (with $)
#
# RULES
#   - NO spaces around "=":
#         name = "Amine"   -> bash: name: command not found
#     With spaces, bash thinks "name" is a COMMAND, and "=" and "Amine"
#     are its arguments.
#   - Names: letters, digits, _ ; never start with a digit.
#         my_var=1  ok     _tmp=1  ok     2var=1  WRONG (command not found)
#   - Case sensitive: name and NAME are TWO different variables.
#   - Convention: lowercase for YOUR variables, UPPERCASE for environment
#     variables (PATH, HOME, USER...). Using lowercase avoids overwriting
#     an important one by accident (e.g. PATH="./bin" breaks every command).
#   - Bash has NO types: every value is a string. "5" is text that
#     arithmetic $(( )) can interpret as a number when you ask it to.
# =============================================================================

name="Amine"
greeting="Welcome to the team"

echo "Hi, $name. $greeting."

# Case sensitivity: NAME was never set, so it's empty.
NAME="SHOUTING"
echo "name=$name  NAME=$NAME"

# A variable can be re-assigned at any time.
name="Shx"
echo "Now name is: $name"

# An empty variable vs an unset one: both print nothing.
empty=""
echo "empty=[$empty]  never_set=[$never_set]"

# Everything is a string: this is concatenation, NOT addition.
a=2
b=3
echo "a+b as text: $a+$b"          # 2+3
echo "a+b as math: $((a + b))"     # 5   (arithmetic: see 03-braces-subst-arith.sh)
