#!/bin/bash
# PW7 – 6: wait with until for /tmp/ready, then print the time waited.
# In another terminal:  touch /tmp/ready
# SECONDS = seconds since the script started (bash sets it).
flag=/tmp/ready
until [[ -f $flag ]]; do
    echo "Waiting for $flag... (${SECONDS}s)"
    sleep 1
done
echo "Ready after ${SECONDS} seconds"
