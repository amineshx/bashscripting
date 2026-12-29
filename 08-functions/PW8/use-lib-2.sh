#!/bin/bash
# PW8 – 4b: second script loading the same library.
source "$(dirname "$0")/lib/utils.sh"
is_number "${1:-}" || die "Usage: $(basename "$0") NUMBER"
if is_even "$1"; then echo "$1 is even"; else echo "$1 is odd"; fi
# NOTE: without "$(dirname "$0")", source lib/utils.sh only works when you
# run the script from its own folder.
