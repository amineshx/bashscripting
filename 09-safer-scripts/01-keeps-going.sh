#!/bin/bash
# =============================================================================
# 01-keeps-going.sh  —  Slide 61: by default, Bash keeps going after an error
# =============================================================================
#
#  A failed command prints an error, and bash runs the NEXT line anyway.
#  If cd fails, every following command runs in the WRONG folder:
#     cd /var/www/myapp        # fails
#     rm -rf ./*               # empties the folder you were in!
#
#  Every command returns an exit code: 0 = success, 1–255 = failure.
#  Your scripts should too: exit 0 on success, exit 1 on failure. cron, CI
#  and other scripts read it.
#
#  START EVERY SCRIPT WITH:
#     #!/bin/bash
#     set -euo pipefail
#  and still write  cd "$dir" || exit 1  for commands that must not fail.
#
#  This demo only uses echo: nothing is deleted.
# =============================================================================

echo "=== without set -e"
bash -c '
    cd /var/www/myapp-does-not-exist
    echo "Deleting old files in $(pwd)   <- would be rm -rf ./* here!"
' 2>&1

echo "=== with set -euo pipefail"
bash -c '
    set -euo pipefail
    cd /var/www/myapp-does-not-exist
    echo "never printed"
' 2>&1
echo "(the script stopped at cd)"
