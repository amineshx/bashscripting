#!/bin/bash
# PW7 – 3: refuse to run as root.  Test: ./rootcheck.sh   then   sudo ./rootcheck.sh
# EUID = effective user id, 0 = root. Read-only, cannot be faked with EUID=5.
if (( EUID == 0 )); then
    echo "Do not run this script as root" >&2
    exit 1
fi
echo "Running as $(id -un) (uid $EUID)"
