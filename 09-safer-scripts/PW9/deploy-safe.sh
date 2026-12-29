#!/bin/bash
# PW9 – 1b: same script with set -euo pipefail: it stops at cd, exit status 1.
# Compare:  ./deploy-unsafe.sh; echo $?     ./deploy-safe.sh; echo $?
set -euo pipefail
app_dir=/var/www/myapp-missing
cd "$app_dir"
echo "Would run: rm -rf $(pwd)/*"
echo "Deploy finished"
