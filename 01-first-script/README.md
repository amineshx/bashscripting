# 01 · First script (slides 4–8)

| File | Concept |
|------|---------|
| `01-hello.sh` | Script structure, shebang (`#!/bin/bash` vs `#!/usr/bin/env bash`) |
| `02-two-ways-to-run.sh` | `./script` vs `bash script`, `$PATH`, `$BASH_VERSION`, the 2 classic errors |
| `03-echo-vs-printf.sh` | `echo` vs `printf`, `%s %d %.2f %-10s %8s` |
| `04-terminal-shortcuts.md` | Ctrl+r/u/k/w/l/c/z/s/q |
| `PW1/` | Solutions to PW1 |

## Cheat sheet

```bash
chmod +x file.sh     # make it executable   (chmod -x removes it)
./file.sh            # run: needs +x, uses the shebang
bash file.sh         # run: no +x needed, shebang ignored
```

**When to use `echo` vs `printf`?** `echo` for a plain message.
`printf` as soon as the format matters (tables, decimals, no newline,
values that may start with `-`). `printf` behaves the same on every system.
