#!/bin/bash
# =============================================================================
# 04-report.sh  —  Slide 59: using the library utils.sh with source
# =============================================================================
# Works from any folder:   cd / && ~/…/08-functions/04-report.sh
# =============================================================================

source "$(dirname "$0")/utils.sh"

for v in 42 abc; do
    if is_number "$v"; then
        echo "$v is a number"
    else
        echo "$v is not a number"
    fi
done
echo "$(to_lower "HELLO World")"
is_number "${1:-}" || die "give a number as first argument (got '${1:-}')"
echo "Thanks for $1"
