# 07 · Control flow (slides 49–54, TP 7 = slide 55)

|              File                   |                  Concept                           |
|-------------------------------------|----------------------------------------------------|
| `01-if-elif-else.sh`                | `if / elif / else / fi`, guard, order of branches  |
| `02-case.sh`                        | `case … esac`, `a \| b)`, glob patterns, `*)`        |
| `03-command-as-condition.sh`        | `if grep -q`, `if ! command -v`, `a && b \|\| c` trap |
| `04-for-loops.sh`                   | lists, globs, `$(ls)` bug, `nullglob`, ranges, C-style |
| `05-while-until-read.sh`            | `while`, `until`, `while IFS= read -r`             |
| `06-pipe-trap-break-continue.sh`    | pipe subshell bug, `< <( )`, `break`, `continue`, `break 2` |
| `PW7/`                              | Solutions to TP 7                                  |

## Cheat sheet
```bash
if cmd; then …; elif …; else …; fi
case $x in a|b) … ;; *) … ;; esac
for f in dir/*.txt; do …; done          # + shopt -s nullglob
for (( i = 0; i < n; i++ )); do …; done
while IFS= read -r line; do …; done < file
while …; do …; done < <(cmd)            # keeps variables, unlike cmd | while
```
