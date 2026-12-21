#!/bin/bash
# =============================================================================
# path-info.sh — split paths into folder / name / extension (no external tools)
# =============================================================================
#
# USAGE
#   ./path-info.sh PATH...
#   find ~/Downloads -maxdepth 1 -type f | ./path-info.sh     (one path per line)
#
# EXAMPLE
#   ./path-info.sh /etc/ssh/sshd_config ~/a/report.final.tar.gz notes.txt .bashrc
#
# CONCEPTS: "$@" (26), ${p%/*} ${p##*/} ${f%.*} ${f##*.} (18),
#   reading stdin when no args + -t 0 (29), printf table (6), ${s:0:n} (17)
# =============================================================================

# Collect paths: from arguments, or from stdin (one per line) if none given.
paths=("$@")
if [[ ${#paths[@]} -eq 0 ]]; then
    if [[ -t 0 ]]; then                         # nothing piped in either
        echo "Usage: $(basename "$0") PATH...   (or pipe paths on stdin)" >&2
        exit 1
    fi
    while IFS= read -r line; do                 # IFS= : keep leading spaces
        paths+=("$line")
    done
fi

fmt='%-28s %-22s %-16s %s\n'
printf "$fmt" "FOLDER" "NAME" "STEM" "EXT"
printf "$fmt" "------" "----" "----" "---"

for p in "${paths[@]}"; do
    # Folder: only if there is a "/" in the path, else "." (like dirname)
    if [[ $p == */* ]]; then dir="${p%/*}"; dir="${dir:-/}"; else dir="."; fi
    name="${p##*/}"

    # Extension rules:
    #   "notes.txt"  -> stem=notes  ext=txt
    #   ".bashrc"    -> hidden file, NOT an extension: stem=.bashrc ext=-
    #   "Makefile"   -> no dot: ext=-
    if [[ $name == ?*.* ]]; then                # at least 1 char before a dot
        stem="${name%.*}"
        ext="${name##*.}"
    else
        stem="$name"
        ext="-"
    fi

    # Truncate long folders from the LEFT so the table stays aligned
    (( ${#dir} > 27 )) && dir="...${dir: -24}"   # ASCII dots: printf pads by BYTES
    printf "$fmt" "$dir" "$name" "$stem" "$ext"
done
