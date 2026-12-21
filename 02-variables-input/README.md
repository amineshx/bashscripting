# 02 · Variables & input (slides 9–16)

|           File                 |                       Concept                                 |
|--------------------------------|---------------------------------------------------------------|
| `01-variables.sh`              | `name=value`, no spaces, naming rules, case sensitivity       |
| `02-quoting.sh`                | `"$var"` vs `$var` vs `'$var'`, word splitting, globbing      |
| `03-braces-subst-arith.sh`     | `${name}`, `$(cmd)`, backticks, `$(( ))`, `(( ))`             |
| `04-shell-vs-env.sh`           | `export`, `VAR=x cmd`, `env`, `$HOME $USER $RANDOM $SECONDS`… |
| `05-default-and-string-ops.sh` | Overview of `${#x} ${x#} ${x%} ${x/}` `${x:-def}`, `readonly` |
| `06-read-input.sh`             | `read -r -p -s -t`, several variables, defaults               |
| `07-comments.sh`               | `#`, when it's not a comment, good vs useless comments        |
| `PW2/`                         | Solutions to PW2                                              |

## Quoting rule of thumb
| Write    | When                                                                     |
|----------|--------------------------------------------------------------------------|
| `"$var"` | **Default.** Every time you use a variable.                              |
| `'text'` | Text with `$ \ !` that must stay literal (printf formats, awk programs). |
| `$var`   | Only inside `[[ ]]`/`(( ))`, or when you *want* word splitting.          |

Interactive scripts can be tested without typing:
`printf 'amine\nsecret\n' | ./06-read-input.sh`
