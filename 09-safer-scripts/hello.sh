#!/bin/bash
# hello.sh — tested by hello.bats (slide 66)
set -euo pipefail
echo "Hello, ${1:?Usage: hello.sh NAME}"
