#!/bin/bash
# =============================================================================
# find-duplicates.sh — find files with the same content (same checksum)
# =============================================================================
#
# USAGE
#   ./find-duplicates.sh DIR...       search these folders (recursively)
#   ./find-duplicates.sh --demo       try it on a temporary folder
#
#   It only LISTS duplicates. It never deletes anything.
#
# EXAMPLES
#   ./find-duplicates.sh --demo
#   ./find-duplicates.sh ~/Pictures ~/Downloads
#
# CONCEPTS USED
#   find -print0 + read -d '' (safe with any file name) (07)
#   associative array checksum -> list of files (05) · "$@" for many dirs (04)
#   functions, local, trap EXIT with a global (08, 09) · numfmt for sizes
# =============================================================================
set -euo pipefail

usage() { echo "Usage: $(basename "$0") DIR... | --demo" >&2; exit 1; }

find_duplicates() {
    declare -A seen=() group=()
    local file sum size groups=0 wasted=0

    # sha256sum prints "SUM  FILE"; -z keeps names with newlines safe.
    while IFS= read -r -d '' file; do
        sum=$(sha256sum -- "$file" | cut -d' ' -f1)
        if [[ -v seen[$sum] ]]; then
            group[$sum]+=$'\n'"    $file"
            size=$(stat -c %s -- "$file")
            wasted=$(( wasted + size ))
        else
            seen[$sum]=$file
            group[$sum]="    $file"
        fi
    done < <(find "$@" -type f -size +0 -print0)

    for sum in "${!group[@]}"; do
        [[ ${group[$sum]} == *$'\n'* ]] || continue     # only one file: skip
        groups=$((groups + 1))
        echo "Same content (${sum:0:12}…):"
        echo "${group[$sum]}"
    done

    if (( groups == 0 )); then
        echo "No duplicates found."
    else
        echo "--- $groups group(s); removing the copies would free $(numfmt --to=iec "$wasted")B"
    fi
}

demo() {
    demo_dir=$(mktemp -d)                    # global: used by the EXIT trap
    trap 'rm -rf "$demo_dir"' EXIT
    mkdir -p "$demo_dir"/{photos,backup}
    echo "holiday" > "$demo_dir/photos/beach.jpg"
    echo "holiday" > "$demo_dir/backup/beach copy.jpg"
    echo "holiday" > "$demo_dir/backup/old.jpg"
    echo "report"  > "$demo_dir/report.txt"
    echo "report"  > "$demo_dir/backup/report.txt"
    echo "unique"  > "$demo_dir/notes.txt"
    echo "Demo folder: $demo_dir"
    (cd "$demo_dir" && find_duplicates .)
}

main() {
    (( $# > 0 )) || usage
    if [[ $1 == --demo ]]; then demo; return; fi
    local d
    for d in "$@"; do
        [[ -d $d ]] || { echo "Not a directory: $d" >&2; exit 1; }
    done
    find_duplicates "$@"
}

main "$@"
