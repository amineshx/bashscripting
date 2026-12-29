#!/bin/bash
# =============================================================================
# calc.sh — a menu calculator (decimals allowed)
# =============================================================================
#
# USAGE
#   ./calc.sh                 interactive menu
#   ./calc.sh A OP B          one calculation:  ./calc.sh 7.5 / 2
#                             OP is + - x / % ^   (x for multiply: * is a glob!)
#
# CONCEPTS USED
#   select menu, PS3, $REPLY (10) · case (07) · functions returning text (08)
#   regex for decimal numbers (06) · awk for decimal math: bash only does
#   whole numbers (05) · stderr + return 1 on errors (08)
# =============================================================================
set -euo pipefail

num_re='^-?[0-9]+(\.[0-9]+)?$'

compute() {                      # compute A OP B -> prints the result
    local a=$1 op=$2 b=$3
    [[ $a =~ $num_re && $b =~ $num_re ]] || { echo "Not a number: $a or $b" >&2; return 1; }
    case $op in
        +|-|/|%|^) ;;
        x|'*')     op='*' ;;
        *)         echo "Unknown operator: $op" >&2; return 1 ;;
    esac
    if [[ $op == / || $op == % ]] && awk -v b="$b" 'BEGIN { exit !(b == 0) }'; then
        echo "Division by zero" >&2; return 1
    fi
    awk -v a="$a" -v b="$b" -v op="$op" 'BEGIN {
        if (op == "+") r = a + b; else if (op == "-") r = a - b
        else if (op == "*") r = a * b; else if (op == "/") r = a / b
        else if (op == "%") r = a % b; else r = a ^ b
        printf "%.10g\n", r }'
}

ask_number() {                   # ask_number PROMPT -> prints a valid number
    local v
    while true; do
        read -rp "$1" v || return 1
        [[ $v =~ $num_re ]] && { echo "$v"; return; }
        echo "  '$v' is not a number" >&2
    done
}

menu() {
    local PS3="Operation (number): " op a b
    select op in Add Subtract Multiply Divide Modulo Power Quit; do
        case $op in
            Add) op=+ ;; Subtract) op=- ;; Multiply) op=x ;;
            Divide) op=/ ;; Modulo) op=% ;; Power) op=^ ;;
            Quit) break ;;
            *) echo "Invalid choice: $REPLY"; continue ;;
        esac
        a=$(ask_number "  first number:  ") || break
        b=$(ask_number "  second number: ") || break
        if result=$(compute "$a" "$op" "$b"); then
            echo "  = $result"
        fi
    done
    echo "Bye"          # also makes menu() end with status 0 after Ctrl+D
}

case $# in
    0) menu ;;
    3) compute "$1" "$2" "$3" ;;
    *) echo "Usage: $(basename "$0") [A OP B]   (OP: + - x / % ^)" >&2; exit 1 ;;
esac
