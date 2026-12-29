# 08 · Functions (slides 56–59, TP 8 = slide 60)

|          File            |                    Concept                               |
|--------------------------|----------------------------------------------------------|
| `01-define-call.sh`      | `name() { … }`, call without `( )`, `$1 $# "$@"`, `main "$@"` |
| `02-local.sh`            | the shared-`i` bug, `local`                              |
| `03-return-results.sh`   | `return N` (status) vs `echo` (result) vs `>&2` (messages) |
| `utils.sh`               | a library: only definitions                              |
| `04-report.sh`           | `source "$(dirname "$0")/utils.sh"`                      |
| `PW8/`                   | Solutions to TP 8                                        |

## Skeleton to copy
```bash
#!/bin/bash
# name.sh — what it does
set -euo pipefail                # see 09-safer-scripts

usage() { echo "Usage: $(basename "$0") ARG" >&2; exit 1; }

do_work() {
    local arg=$1
    echo "result for $arg"       # result -> stdout
}

main() {
    [[ $# -eq 1 ]] || usage
    do_work "$1"
}

main "$@"
```
