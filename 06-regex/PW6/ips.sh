#!/bin/bash
# PW6 – 5: every IPv4 in a line (while loop), then in a log file (grep -Eo).
re='([0-9]{1,3}\.){3}[0-9]{1,3}'

text="from 10.0.0.1 to 192.168.1.20 via 172.16.0.254"
echo "--- while loop"
while [[ $text =~ $re ]]; do
    echo "${BASH_REMATCH[0]}"
    text=${text#*"${BASH_REMATCH[0]}"}
done

echo "--- grep -Eo on a file"
log=$(mktemp)
printf '%s\n' "10.0.0.1 GET /" "8.8.8.8 GET /a" "10.0.0.1 POST /b" > "$log"
grep -Eo "$re" "$log" | sort | uniq -c | sort -rn
rm -f "$log"
