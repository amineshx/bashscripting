#!/bin/bash
# =============================================================================
# todo.sh — a tiny to-do list saved in a text file
# =============================================================================
#
# USAGE
#   ./todo.sh add "TEXT"     add a task
#   ./todo.sh list           show the tasks with their numbers
#   ./todo.sh done N         remove task number N
#   ./todo.sh clear          remove all tasks (asks first)
#
# ENVIRONMENT
#   TODO_FILE   where the list is saved   (default: ~/.todo.txt)
#
# EXAMPLES
#   TODO_FILE=/tmp/t.txt ./todo.sh add "buy milk"
#   TODO_FILE=/tmp/t.txt ./todo.sh list
#   TODO_FILE=/tmp/t.txt ./todo.sh done 1
#
# CONCEPTS USED
#   sub-commands with case (07) · functions + main "$@" (08)
#   mapfile into an array, "${!a[@]}" (05) · =~ to check N (06)
#   set -euo pipefail, ${VAR:-default} (09) · >> append, > rewrite (04)
# =============================================================================
set -euo pipefail

todo_file=${TODO_FILE:-$HOME/.todo.txt}

usage() {
    echo "Usage:" >&2
    sed -n '7,10p' "$0" | sed -E 's/^# {0,1}//' >&2
    exit 1
}

die() { echo "todo: $*" >&2; exit 1; }

load() {                                  # file -> global array "tasks"
    tasks=()
    [[ -f $todo_file ]] && mapfile -t tasks < "$todo_file"
    return 0
}

cmd_add() {
    [[ -n ${1:-} ]] || die "nothing to add"
    printf '%s\n' "$*" >> "$todo_file"
    echo "Added: $*"
}

cmd_list() {
    load
    if (( ${#tasks[@]} == 0 )); then
        echo "Nothing to do"
        return
    fi
    local i
    for i in "${!tasks[@]}"; do
        printf '%3d. %s\n' $(( i + 1 )) "${tasks[i]}"
    done
}

cmd_done() {
    local n=${1:-}
    [[ $n =~ ^[0-9]+$ ]] || die "give a task number"
    load
    (( n >= 1 && n <= ${#tasks[@]} )) || die "no task number $n"
    echo "Done: ${tasks[n-1]}"
    unset 'tasks[n-1]'
    if (( ${#tasks[@]} > 0 )); then
        printf '%s\n' "${tasks[@]}" > "$todo_file"   # rewrite without it
    else
        : > "$todo_file"                              # empty the file
    fi
}

cmd_clear() {
    local answer
    read -rp "Delete all tasks? [y/N] " answer
    case $answer in
        [Yy] | [Yy][Ee][Ss]) : > "$todo_file"; echo "Cleared" ;;
        *)                   echo "Kept" ;;
    esac
}

main() {
    local cmd=${1:-list}
    (( $# > 0 )) && shift
    case $cmd in
        add)          cmd_add "$@" ;;
        list | ls)    cmd_list ;;
        done | rm)    cmd_done "$@" ;;
        clear)        cmd_clear ;;
        -h | --help)  usage ;;
        *)            echo "Unknown command: $cmd" >&2; usage ;;
    esac
}

main "$@"
