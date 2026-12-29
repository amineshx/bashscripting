# Bash scripting — Part 1: the basics

Course workspace for the slides *"Bash scripting Part 1, the basics"* (slides 1–73).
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
├── 05-arrays-tests/            slides 33–38 arrays, declare -A, mapfile, [[ ]], file/string/number tests
│   └── PW5/                    (TP 5, slide 48)
├── 06-regex/                   slides 39–46 =~, ERE building blocks, BASH_REMATCH, validation, grep -E / sed -E
│   └── PW6/                    (TP 6, slide 47)
├── 07-control-flow/            slides 49–54 if/elif, case, for, while/until, read loops, pipe trap, break
│   └── PW7/
├── 08-functions/               slides 56–59 functions, local, return vs echo, source a library
│   └── PW8/
├── 09-safer-scripts/           slides 61–66 set -euo pipefail, trap/mktemp, getopts, bash -x/-n, ShellCheck, Bats
│   └── PW9/
├── 10-putting-together/        slides 68–73 alias/function/script, common errors, recap
│   └── PW10/                   final project: status.sh (+ status.bats)
├── 11-real-scripts/            16 complete tools: backup, todo, password-gen, log-summary, organize-files, calc…
└── 12-simple-scripts/          22 very short entry-level scripts + data/ files to read
```

Folder numbers follow the order of the slides. On the slides, block 04
(arrays, tests and regex) is split into `05-arrays-tests` and `06-regex`,
so from there each folder is one ahead of its block number.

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
