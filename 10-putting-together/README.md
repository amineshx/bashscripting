# 10 · Putting it together (slides 68–72, TP 10 = slide 72, recap = slide 73)

|          File            |                      Concept                           |
|--------------------------|--------------------------------------------------------|
| `01-own-commands.sh`     | alias vs function vs script in `PATH`; why a script cannot `cd` for you |
| `bashrc-snippet.sh`      | aliases and functions to copy into `~/.bashrc`         |
| `02-common-errors.sh`    | reproduces every error message from slide 71, with the fix |
| `PW10/status.sh`         | **the final project**: server status report            |
| `PW10/status.bats`       | Bats tests for `status.sh`                             |

## The final project: `PW10/status.sh`
```bash
./PW10/status.sh            # full report
./PW10/status.sh -w 50      # warn when a disk is 50 % full or more
./PW10/status.sh --menu     # select menu
./PW10/status.sh -h
bats PW10/status.bats       # tests (sudo apt install bats)
```

Install it as the command `status`:
```bash
mkdir -p ~/.local/bin
cp PW10/status.sh ~/.local/bin/status
chmod +x ~/.local/bin/status
command -v status           # -> ~/.local/bin/status
status -w 70
```

## Recap: ten habits to take away
1. Shebang on line 1, then `set -euo pipefail`
2. No spaces around `=`
3. Double-quote every variable: `"$var"`
4. Use `"$@"` to pass arguments on
5. Use `[[ ]]` for tests, `(( ))` for numbers
6. `read -r`, always
7. Errors to stderr with `>&2`, then `exit 1`
8. `local` for every function variable
9. Clean up with `trap … EXIT`
10. Run `shellcheck` before you share a script

Next: Part 2, Advanced Bash: parameter expansion, grep / sed / awk, JSON and APIs, jobs and signals, cron, testing.
