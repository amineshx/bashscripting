#!/bin/bash
# PW8 – 4a: first script loading lib/utils.sh. Run it from anywhere: cd / && path/to/use-lib-1.sh
source "$(dirname "$0")/lib/utils.sh"
echo "2 + 40 = $(add 2 40)"
