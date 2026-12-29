#!/bin/bash
# PW5 – 4: one line each with && / ||
[[ -e /etc/passwd ]] && echo "/etc/passwd exists"      || echo "/etc/passwd missing"
[[ -d /etc ]]        && echo "/etc is a directory"     || echo "/etc is not a directory"
[[ -r /etc/shadow ]] && echo "I can read /etc/shadow"  || echo "I cannot read /etc/shadow"
# a && b || c is safe here because b (echo) cannot fail.
