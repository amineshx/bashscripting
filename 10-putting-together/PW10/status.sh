#!/bin/bash
# =============================================================================
# status.sh  —  TP 10 (slides 69–72): a server status report
# =============================================================================
#
#  Usage: status.sh [-w PERCENT] [--menu] [-h]
#
#   -w N      warn when a filesystem is N % full or more (default 80)
#   --menu    choose the checks from a select menu
#   -h        this help
#
#  One function per check, called in order by main:
#   show_system         hostname, kernel, uptime
#   show_load           load average vs number of CPUs
#   show_memory         free -h
#   show_disk           df, with a warning above the limit
#   show_top_processes  top 5 by CPU
#   show_failed_units   systemctl --failed (bonus, skipped without systemd)
#
#  Exit status: 0 = all good, 1 = bad usage, 2 = at least one disk warning
#  (so cron or another script can react).
#
#  Install:  cp status.sh ~/.local/bin/status && chmod +x ~/.local/bin/status
# =============================================================================
set -euo pipefail

disk_warning=80
warnings=0

usage() {
    sed -n '6,11p' "$0" | sed -E 's/^# {0,2}//' >&2
    exit 1
}

title() {
    printf '\n== %s ==\n' "$1"
}

show_system() {
    title "System"
    printf '%-10s %s\n' "Host:" "$(hostname)"
    printf '%-10s %s\n' "Kernel:" "$(uname -r)"
    printf '%-10s %s\n' "Uptime:" "$(uptime -p 2>/dev/null || uptime)"
    printf '%-10s %s\n' "Users:" "$(who | wc -l) logged in"
}

show_load() {
    title "Load"
    local one five fifteen _ cpus
    read -r one five fifteen _ < /proc/loadavg
    cpus=$(nproc)
    printf 'Load: %s (1 min)  %s (5 min)  %s (15 min) on %s CPU(s)\n' \
        "$one" "$five" "$fifteen" "$cpus"
    # load is a decimal: compare with awk, not (( ))
    if awk -v l="$one" -v c="$cpus" 'BEGIN { exit !(l > c) }'; then
        echo "Warning: load is higher than the number of CPUs"
    fi
}

show_memory() {
    title "Memory"
    free -h
}

show_disk() {
    title "Disk (warning at ${disk_warning} %)"
    local usage mount
    df -h -x tmpfs -x devtmpfs -x squashfs -x overlay 2>/dev/null \
        || df -h
    while read -r usage mount; do
        usage="${usage%\%}"
        [[ $usage =~ ^[0-9]+$ ]] || continue
        if (( usage >= disk_warning )); then
            echo "Warning: $mount is ${usage}% full"
            warnings=$((warnings + 1))
        fi
    done < <(df --output=pcent,target -x tmpfs -x devtmpfs -x squashfs -x overlay 2>/dev/null | tail -n +2)
}

show_top_processes() {
    title "Top 5 processes by CPU"
    ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6
}

show_failed_units() {
    command -v systemctl > /dev/null || return 0
    [[ -d /run/systemd/system ]] || return 0     # systemd not running (container, WSL…)
    title "Failed services"
    local failed
    failed=$(systemctl --failed --no-legend --plain 2>/dev/null | awk '{print $1}') || true
    if [[ -n $failed ]]; then
        echo "$failed" | sed 's/^/Failed: /'
    else
        echo "None"
    fi
}

report() {
    show_system
    show_load
    show_memory
    show_disk
    show_top_processes
    show_failed_units
}

menu() {
    local PS3="Choose a check: "
    local check
    select check in System Load Memory Disk Processes All Quit; do
        case "$check" in
            System)    show_system ;;
            Load)      show_load ;;
            Memory)    show_memory ;;
            Disk)      show_disk ;;
            Processes) show_top_processes ;;
            All)       report ;;
            Quit)      break ;;
            *)         echo "Invalid option: $REPLY" ;;
        esac
    done
}

main() {
    local use_menu=false
    # getopts has no long options: handle --menu ourselves first
    local args=()
    for a in "$@"; do
        case $a in
            --menu) use_menu=true ;;
            --help) usage ;;
            *)      args+=("$a") ;;
        esac
    done
    set -- "${args[@]+"${args[@]}"}"     # safe with set -u when empty

    local opt
    while getopts ":w:h" opt; do
        case $opt in
            w) disk_warning=$OPTARG ;;
            h) usage ;;
            :) echo "-$OPTARG needs a value" >&2; usage ;;
            *) echo "Unknown option: -$OPTARG" >&2; usage ;;
        esac
    done
    shift $((OPTIND - 1))
    (( $# == 0 )) || { echo "Unexpected argument: $1" >&2; usage; }

    if [[ ! $disk_warning =~ ^[0-9]+$ ]] || (( disk_warning > 100 )); then
        echo "-w needs a percentage between 0 and 100, got: $disk_warning" >&2
        exit 1
    fi

    if $use_menu; then
        menu
    else
        echo "Status report — $(date '+%Y-%m-%d %H:%M:%S')"
        report
    fi

    (( warnings == 0 )) || exit 2
}

main "$@"
