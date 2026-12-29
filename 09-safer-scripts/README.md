# 09 · Safer scripts & debugging (slides 61–66, TP 9 = slide 67)

|          File              |                       Concept                            |
|----------------------------|----------------------------------------------------------|
| `01-keeps-going.sh`        | bash ignores errors by default, exit codes               |
| `02-set-euo-pipefail.sh`   | `-e`, `-u`, `pipefail`, what `-e` misses, `|| true`       |
| `03-trap-mktemp.sh`        | `mktemp`, `mktemp -d`, `trap cleanup EXIT`, `INT`         |
| `04-getopts-log.sh`        | `getopts ":vo:h"`, `$OPTARG`, `OPTIND`, `log()` to stderr |
| `05-debugging.sh`          | `bash -x`, `set -x/+x`, `PS4`, `bash -n`                 |
| `clean_backups.sh`         | ShellCheck SC2115 / SC2086, `${var:?}`                   |
| `hello.sh` + `hello.bats`  | a Bats test: `bats hello.bats`                           |
| `PW9/`                     | Solutions to TP 9                                        |

## The header of every script
```bash
#!/bin/bash
# name.sh — one line on what it does
set -euo pipefail

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
```

Tools: `sudo apt install shellcheck bats`
