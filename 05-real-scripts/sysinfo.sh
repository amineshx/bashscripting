#!/bin/bash
# =============================================================================
# sysinfo.sh — a one-screen system report, optionally saved to a file
# =============================================================================
#
# USAGE
#   ./sysinfo.sh            print the report
#   ./sysinfo.sh FILE       print it AND save it to FILE (via tee)
#
# CONCEPTS: built-in variables $USER $HOSTNAME $SECONDS (12),
#   $(command) (11), printf columns (6), IFS read splitting (22),
#   pipes (30), 2>/dev/null for optional tools (29), tee (31),
#   ${var:-n/a} fallbacks (21), { ...; } to redirect a whole group.
# =============================================================================

out="${1:-}"          # optional output file

# Helper: one aligned "label: value" line. %-14s = label column 14 wide.
row() { printf '  %-14s %s\n' "$1:" "$2"; }

# The whole report is built inside { ... } so we can send ALL its output
# through one pipe at the end (to tee or just to the screen).
report() {
    echo "=================== SYSTEM REPORT ==================="
    row "Date"     "$(date '+%F %T')"
    row "User"     "$USER"
    row "Hostname" "${HOSTNAME:-$(hostname)}"

    # /etc/os-release contains lines like:  PRETTY_NAME="Kali GNU/Linux Rolling"
    # grep keeps that line, cut keeps what's after "=", ${x//\"/} removes quotes.
    os=$(grep '^PRETTY_NAME=' /etc/os-release 2>/dev/null | cut -d= -f2)
    row "OS"       "${os//\"/}"
    row "Kernel"   "$(uname -r)"
    row "Bash"     "$BASH_VERSION"

    # uptime -p prints "up 3 hours, 2 minutes": drop the leading "up "
    up=$(uptime -p 2>/dev/null)
    row "Uptime"   "${up#up }"

    # /proc/loadavg: "0.52 0.48 0.40 1/923 12345" -> first 3 fields
    read -r l1 l5 l15 _ < /proc/loadavg
    row "Load"     "$l1 (1m)  $l5 (5m)  $l15 (15m)"
    row "CPUs"     "$(nproc)"

    # free -h: line 2 starts with "Mem:"; fields: total used free ...
    read -r _ mem_total mem_used _ < <(free -h | grep '^Mem:')
    row "Memory"   "$mem_used used / $mem_total"

    # df -h /: 2nd line, fields: fs size used avail use% mount
    read -r _ d_size d_used _ d_pct _ < <(df -h / | tail -1)
    row "Disk /"   "$d_used used / $d_size ($d_pct)"

    ip_addr=$(hostname -I 2>/dev/null)
    row "IP"       "${ip_addr%% *}"            # first address only
    row "Logged in" "$(who | wc -l) session(s)"

    echo "---------------- top 5 by memory --------------------"
    # ps: pid, %mem, command name; sorted by memory, biggest first
    ps -eo pid,pmem,comm --sort=-pmem | head -6
    echo "====================================================="
    echo "(generated in ${SECONDS}s)"
}

if [[ -n $out ]]; then
    report | tee "$out"            # screen + file
    echo "Saved to $out" >&2       # info message on stderr: not saved in the file
else
    report
fi
