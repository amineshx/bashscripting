#!/bin/bash
# =============================================================================
# log-summary.sh — summarize a web-server access log
# =============================================================================
#
# USAGE
#   ./log-summary.sh [-n TOP] [LOGFILE]
#
#   LOGFILE   an access log (nginx/apache "combined" format)
#             no file = a built-in sample log
#   -n TOP    how many IPs / pages to show (default 5)
#
# EXAMPLES
#   ./log-summary.sh
#   sudo ./log-summary.sh -n 10 /var/log/nginx/access.log
#
# CONCEPTS USED
#   regex + BASH_REMATCH to split a line (06) · associative arrays to count (05)
#   while IFS= read -r ... done < file (07) · getopts (09)
#   functions + local, printf tables (08, 01) · sort -rn | head (04)
# =============================================================================
set -euo pipefail

top=5

usage() { echo "Usage: $(basename "$0") [-n TOP] [LOGFILE]" >&2; exit 1; }

sample_log() {
    cat <<'LOG'
10.0.0.1 - - [21/Dec/2026:10:00:01 +0100] "GET / HTTP/1.1" 200 512
10.0.0.1 - - [21/Dec/2026:10:00:02 +0100] "GET /about HTTP/1.1" 200 1024
192.168.1.20 - - [21/Dec/2026:10:01:10 +0100] "POST /login HTTP/1.1" 401 64
192.168.1.20 - - [21/Dec/2026:10:01:12 +0100] "POST /login HTTP/1.1" 401 64
192.168.1.20 - - [21/Dec/2026:10:01:15 +0100] "POST /login HTTP/1.1" 200 128
172.16.0.5 - - [21/Dec/2026:10:02:00 +0100] "GET /missing.png HTTP/1.1" 404 0
10.0.0.1 - - [21/Dec/2026:10:03:30 +0100] "GET / HTTP/1.1" 200 512
8.8.8.8 - - [21/Dec/2026:10:04:00 +0100] "GET /admin HTTP/1.1" 403 0
10.0.0.1 - - [21/Dec/2026:10:05:00 +0100] "GET /api/data HTTP/1.1" 500 0
this line is broken
LOG
}

print_top() {                    # print_top TITLE ARRAY_NAME
    local title=$1
    local -n counts=$2           # -n: a reference to the array named in $2
    local key
    echo "--- $title"
    for key in "${!counts[@]}"; do
        printf '%6d  %s\n' "${counts[$key]}" "$key"
    done | sort -rn | head -n "$top"
}

summarize() {
    # IP - - [date] "METHOD PATH PROTO" STATUS SIZE
    local re='^([0-9.]+) [^ ]+ [^ ]+ \[[^]]+\] "([A-Z]+) ([^ ]+) [^"]*" ([0-9]{3}) ([0-9]+|-)'
    local line total=0 bad=0 bytes=0
    declare -A ips=() pages=() statuses=()

    while IFS= read -r line; do
        if [[ ! $line =~ $re ]]; then
            bad=$((bad + 1))
            continue
        fi
        total=$((total + 1))
        ips[${BASH_REMATCH[1]}]=$(( ${ips[${BASH_REMATCH[1]}]:-0} + 1 ))
        pages[${BASH_REMATCH[3]}]=$(( ${pages[${BASH_REMATCH[3]}]:-0} + 1 ))
        statuses[${BASH_REMATCH[4]}]=$(( ${statuses[${BASH_REMATCH[4]}]:-0} + 1 ))
        [[ ${BASH_REMATCH[5]} == - ]] || bytes=$(( bytes + BASH_REMATCH[5] ))
    done

    echo "Requests: $total   unreadable lines: $bad   data sent: $(( bytes / 1024 )) KiB"
    print_top "Top IPs" ips
    print_top "Top pages" pages
    print_top "Status codes" statuses

    local errors=0 code
    for code in "${!statuses[@]}"; do
        (( code >= 400 )) && errors=$(( errors + statuses[$code] ))
    done
    (( total > 0 )) && echo "--- Errors (4xx/5xx): $errors of $total ($(( errors * 100 / total )) %)"
    return 0
}

while getopts ":n:h" opt; do
    case $opt in
        n) top=$OPTARG ;;
        *) usage ;;
    esac
done
shift $((OPTIND - 1))
[[ $top =~ ^[0-9]+$ ]] || usage

if (( $# == 0 )); then
    echo "(no file given: using a sample log)"
    summarize < <(sample_log)
else
    [[ -r $1 ]] || { echo "Cannot read: $1" >&2; exit 1; }
    summarize < "$1"
fi
