# 04 · Arguments & redirection (slides 25–32)

|       File            |                 Concept                        |
|-----------------------|------------------------------------------------|
| `01-args.sh`          | `$0 $1..$9 ${10} $#`                           |
| `02-show-args.sh`     | `"$@"` vs `$*` vs `"$*"`                       |
| `03-shift.sh`         | `shift`, action + file list                    |
| `04-check-args.sh`    | usage on stderr, `exit 1`, `$?`, `--`          |
| `05-streams.sh`       | stdin/stdout/stderr, `>&2`                     |
| `06-redirection.sh`   | `> >> 2> 2>&1 &> < /dev/null`, order matters   |
| `07-pipes-heredoc.sh` | `|`, `|&`, `<<<`, `<<EOF`, `<<'EOF'`, `<<-EOF` |
| `08-tee.sh`           | `tee`, `tee -a`, the `sudo >` trap             |
| `PW4/`                | Solutions to PW4                               |

## Redirection cheat sheet
|         Write               |               Effect                  |
|-----------------------------|---------------------------------------|
| `cmd > f`                   | stdout → f (**replaces**)             |
| `cmd >> f`                  | stdout → f (append)                   |
| `cmd 2> f`                  | stderr → f                            |
| `cmd > f 2>&1` / `cmd &> f` | both → f                              |
| `cmd 2>/dev/null`           | discard errors                        |
| `cmd < f`                   | stdin ← f                             |
| `cmd <<< "$s"`              | stdin ← one string                    |
| `a | b` / `a |& b`          | stdout (and stderr) of a → stdin of b |
| `… | sudo tee f`            | write a root-owned file               |
