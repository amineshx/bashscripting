#!/bin/bash
# =============================================================================
# backup.sh — make a timestamped .tar.gz backup of a folder
# =============================================================================
#
# USAGE
#   ./backup.sh SOURCE_DIR [DEST_DIR]
#
#   SOURCE_DIR  folder to back up                         (required)
#   DEST_DIR    where to put the archive  (default: $BACKUP_DIR or ~/backups)
#
# ENVIRONMENT (optional overrides — slide 12/21)
#   BACKUP_DIR  default destination when DEST_DIR is not given
#   VERBOSE     set to anything (VERBOSE=1) to list every archived file
#
# EXAMPLES
#   ./backup.sh ~/Documents
#   ./backup.sh ~/Documents /mnt/usb
#   VERBOSE=1 ./backup.sh ../01-first-script /tmp
#
# CONCEPTS USED (slide numbers)
#   args + usage on stderr + exit 1 (25,27) · ${x:-default} ${x:+alt} (21)
#   ${p##*/} ${p%/} (18) · $(date) (11) · redirection 2>&1, >>, tee -a (29,31)
#   here-doc for the help text (30) · printf (6)
# =============================================================================

# ---- 1. Help text (here-document, quoted so $ stays literal) -----------------
usage() {
    cat <<'EOF'
Usage: backup.sh SOURCE_DIR [DEST_DIR]
Creates DEST_DIR/<name>-YYYY-MM-DD_HHMMSS.tar.gz
Env: BACKUP_DIR (default dest), VERBOSE=1 (list files)
EOF
}

# ---- 2. Check the arguments --------------------------------------------------
# Help requested? (exit 0 = not an error)
if [[ $1 == "-h" || $1 == "--help" ]]; then
    usage
    exit 0
fi

# 1 or 2 arguments, nothing else. Otherwise: usage to STDERR + exit 1.
if [[ $# -lt 1 || $# -gt 2 ]]; then
    usage >&2
    exit 1
fi

# ---- 3. Read arguments, apply defaults ---------------------------------------
src="${1%/}"                              # drop a trailing "/" : "docs/" -> "docs"
dest="${2:-${BACKUP_DIR:-$HOME/backups}}" # arg 2, else $BACKUP_DIR, else ~/backups

if [[ ! -d $src ]]; then                  # -d = "is an existing directory"
    echo "Error: '$src' is not a directory" >&2
    exit 1
fi

# ---- 4. Build the archive name -----------------------------------------------
# realpath gives the absolute path, so "." becomes e.g. "/home/amine/docs"
# and ${..##*/} then gives a real folder name ("docs") instead of ".".
abs_src=$(realpath -- "$src")
name="${abs_src##*/}"                     # basename without starting a program
stamp=$(date +%F_%H%M%S)                  # 2026-12-21_183015
archive="$dest/${name}-${stamp}.tar.gz"
log="$dest/backup.log"

mkdir -p -- "$dest"                       # -p: no error if it already exists

# ---- 5. Do the backup ---------------------------------------------------------
# tar options:
#   -c create  -z gzip  -f FILE output file
#   -C DIR     "go into DIR first", so the archive contains "docs/..."
#              and not "/home/amine/docs/..."
#   ${VERBOSE:+-v}  adds -v ONLY when VERBOSE has a value (slide 21)
printf 'Backing up %s -> %s\n' "$abs_src" "$archive"

if tar -cz ${VERBOSE:+-v} -f "$archive" -C "${abs_src%/*}" -- "$name"; then
    size=$(du -h -- "$archive" | cut -f1)       # human-readable size, 1st column
    # tee -a : show the line AND append it to the log file (slide 31)
    echo "$(date '+%F %T') OK    $abs_src -> $archive ($size)" | tee -a "$log"
else
    echo "$(date '+%F %T') FAIL  $abs_src" >> "$log"
    echo "Error: tar failed, see messages above" >&2
    rm -f -- "$archive"                         # don't leave a broken archive
    exit 1
fi
