# 11 · Real scripts

Complete, commented tools that use what the course teaches.
Each has a usage block at the top and handles bad input.
Scripts that create, move or delete files have a `--demo` mode that works in
a temporary folder, or a dry run (`-n`).

## Part A: tools built with slides 1–32

|       Script      |                     What it does                        |               Main concepts                            |
|-------------------|---------------------------------------------------------|--------------------------------------------------------|
| `backup.sh`       | Timestamped `.tar.gz` of a folder, with a log           | args check, `${x:-def}`, `${x:+alt}`, `tee -a`, stderr |
| `bulk-rename.sh`  | Spaces → `_`, lowercase extensions, prefix, **dry run** | option parsing + `shift`, `${f// /_}`, `${ext,,}`      |
| `sysinfo.sh`      | One-screen system report, optionally saved              | `$(cmd)`, `read` splitting, `printf`, `tee`            |
| `receipt-calc.sh` | Receipt with a computed total from CSV lines            | `IFS=, read`, integer math in cents, `< file`          |
| `gen-config.sh`   | Generates a web-server config                           | `${VAR:?}`, here-doc expanded **and** quoted           |
| `path-info.sh`    | Folder / name / stem / ext table for paths              | `# ## % %%`, `"$@"` or stdin                           |

They use `if`, `case`, `while` and `local` from `07-control-flow` and
`08-functions`; the comments explain each line where they appear.

## Part B: everyday tools using slides 33–73

|        Script         |                      What it does                         |                     Main concepts                                |
|-----------------------|-----------------------------------------------------------|------------------------------------------------------------------|
| `todo.sh`             | To-do list in a text file: `add`, `list`, `done N`, `clear` | sub-commands with `case`, `mapfile`, `unset 'a[i]'`, `main "$@"` |
| `guess-number.sh`     | Guess the number, with hints and a try counter            | `$RANDOM`, `while true` + `break`/`continue`, `=~` on input       |
| `password-gen.sh`     | Random passwords: length, count, symbols                  | `getopts`, `${s:i:1}`, `/dev/urandom` (why not `$RANDOM`)        |
| `organize-files.sh`   | Sorts a folder into Images/, Documents/, … (`-n` dry run) | `case` globs on `${f,,}`, `nullglob`, `declare -A` counts, `mv -n --` |
| `timer.sh`            | Countdown: `90`, `25m`, `1m30s`                           | regex + `BASH_REMATCH`, `printf '\r'`, `trap … INT`              |
| `log-summary.sh`      | Top IPs, pages, status codes of an access log             | regex to split a line, `declare -A`, `local -n`, `sort -rn`      |
| `find-duplicates.sh`  | Lists files with the same content (never deletes)         | `find -print0` + `read -d ''`, `sha256sum`, `[[ -v a[k] ]]`       |
| `contacts-check.sh`   | Validates a `name,email,phone` CSV, prints a clean list   | `IFS=, read`, validation regexes, `${s//[ .-]/}`, exit 2         |
| `word-freq.sh`        | Most frequent words, with a bar chart                     | `tr`, `grep -E`, `declare -A`, files or stdin                    |
| `calc.sh`             | Menu calculator with decimals                             | `select`, `PS3`, `$REPLY`, `awk` for decimal math                |

## Try them

```bash
./backup.sh ../01-first-script /tmp/backups
./bulk-rename.sh -h
./sysinfo.sh
./receipt-calc.sh
DOMAIN=shx.dev SSL=1 ./gen-config.sh -
./path-info.sh /etc/ssh/sshd_config ~/a/report.final.tar.gz .bashrc

./todo.sh add "finish TP 10"; ./todo.sh list; ./todo.sh done 1
./guess-number.sh 50
./password-gen.sh -l 20 -n 3 -s
./organize-files.sh --demo          # then: ./organize-files.sh -n ~/Downloads
./timer.sh 10 "Tea is ready"
./log-summary.sh                    # sample log; or a real one with sudo
./find-duplicates.sh --demo
./contacts-check.sh
./word-freq.sh -n 5 ../README.md
./calc.sh                           # or: ./calc.sh 7.5 / 2
```
