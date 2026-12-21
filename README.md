# Bash scripting — Part 1: the basics

Course workspace for the slides *"Bash scripting Part 1, the basics"* (slides 1–32).
Every concept from the slides has its own runnable, commented script.
Each `PWN/` folder has the solutions to the hands-on exercises.

```
.
├── 01-first-script/            slides 4–8   shebang, chmod, ./ vs bash, echo vs printf, shortcuts
│   └── PW1/
├── 02-variables-input/         slides 9–16  variables, quoting, $( ), $(( )), export, read, comments
│   └── PW2/
├── 03-strings-in-depth/        slides 17–24 ${s:pos:len}, # ## % %%, / //, ^^ ,,, :- := :+ :?, IFS, arrays
│   └── PW3/
├── 04-arguments-redirection/   slides 25–32 $1 "$@" shift, streams, > >> 2>&1, pipes, here-docs, tee
│   └── PW4/
└── 05-real-scripts/            complete tools: backup, bulk-rename, sysinfo, receipt, config gen, path-info
```

## How to read this workspace
1. Open the `README.md` in a chapter folder: it has a table of files and a cheat sheet.
2. Read a script top to bottom. The header comment explains the concept, its
   **options**, and **when to use it and when not to**.
3. Run it and compare with the expected output written in the comments:
   ```bash
   cd 03-strings-in-depth
   ./02-prefix-suffix.sh
   ```
4. Do the PW (Practical Work, "TP" on the slides) yourself first, then compare with `PWN/`.

Scripts that create, rename or delete files only do it inside a temporary
folder (`mktemp -d`), so running them is safe.

Interactive scripts can be fed input without typing:
`printf 'amine\nsecret\n' | ./02-variables-input/06-read-input.sh`

## The 10 rules from Part 1
1. Shebang on line 1: `#!/bin/bash` (or `#!/usr/bin/env bash`).
2. `chmod +x` then `./script.sh`.
3. `name=value`: never put spaces around `=`.
4. **Always** write `"$var"` with double quotes.
5. `printf` when the format matters, `echo` for plain messages.
6. `read -r` every time.
7. Loop over / pass on arguments with `"$@"`, never `$*`.
8. Errors go to stderr (`>&2`), followed by `exit 1`.
9. `> f 2>&1`, not `2>&1 > f`.
10. `| sudo tee file`, not `sudo cmd > file`.
