#!/bin/bash
# =============================================================================
# 02-set-euo-pipefail.sh  —  Slide 62: set -euo pipefail, one option at a time
# =============================================================================
#
#   set -e            stop at the first command that FAILS
#   set -u            stop on a variable that was never SET (typos: $backup_dri)
#   set -o pipefail   a pipeline fails if ANY command in it fails,
#                     not only the last one
#
#  A variable allowed to be empty/unset under -u? Give it a default:
#     "${1:-}"   "${name:-guest}"
#
#  What set -e does NOT catch (on purpose):
#   - commands in an if / while test, or before && / ||
#  Traps:
#   - (( count++ )) when count is 0 has status 1 -> the script STOPS.
#     Write count=$((count + 1)).
#   - local v=$(cmd) hides cmd's failure (status of "local" = 0).
#     Declare first, assign on the next line:  local v;  v=$(cmd)
#  Allow a failure on purpose:   grep -c ERROR app.log || true
#
#  Each demo runs in its own bash -c so this script keeps going.
# =============================================================================

demo() {   # demo TITLE CODE
    echo "=== $1"
    bash -c "$2" 2>&1 | sed 's/^/    /'
    echo "    -> exit status ${PIPESTATUS[0]}"
}

demo "-e: stops at the failure" \
     'set -e; ls /nope; echo "not reached"'

demo "-u: catches a typo" \
     'set -u; backup_dir=/tmp; echo "Saving to $backup_dri"; echo "not reached"'

demo "-u with a default: fine" \
     'set -u; echo "first arg: [${1:-}]  user: ${name:-guest}"'

demo "without pipefail: the failure is hidden" \
     'set -e; cat /nope | sort; echo "status was 0, script went on"'

demo "with pipefail: caught" \
     'set -eo pipefail; cat /nope | sort; echo "not reached"'

demo "(( count++ )) trap" \
     'set -e; count=0; (( count++ )); echo "not reached"'

demo "count=\$((count + 1)) is safe" \
     'set -e; count=0; count=$((count + 1)); echo "count=$count"'

demo "local v=\$(cmd) hides the failure" \
     'set -e; f() { local v=$(false); echo "still running, v=[$v]"; }; f'

demo "declare, then assign: caught" \
     'set -e; f() { local v; v=$(false); echo "not reached"; }; f'

demo "|| true: allowed failure" \
     'set -eo pipefail; n=$(grep -c ERROR /dev/null || true); echo "errors: $n"'
