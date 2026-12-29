#!/bin/bash
# PW9 – 2: a typo caught by set -u, a pipeline failure caught by pipefail.
echo "--- typo, without / with set -u"
bash -c 'backup_dir=/srv; echo "target: [$backup_dri]"; echo "went on"' 2>&1
bash -c 'set -u; backup_dir=/srv; echo "target: [$backup_dri]"; echo "went on"' 2>&1 || true

echo "--- pipeline, without / with pipefail"
bash -c 'set -e; sort /missing.txt | head -1; echo "went on (status of head = 0)"' 2>&1
bash -c 'set -eo pipefail; sort /missing.txt | head -1; echo "went on"' 2>&1 || echo "stopped: status $?"
