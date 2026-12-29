# 12 · Simple scripts

Very short, entry-level scripts: read input, do a small job, print the
result. No options, no tricks. Read one, run it, change it.

Run them **from this folder** (they use `data/`):

```bash
cd 12-simple-scripts
./01-hello.sh
./14-sum-file.sh
./11-read-file.sh data/scores.txt     # most file scripts take another file too
```

| Script | What it does |
|---|---|
| `01-hello.sh` | Ask your name, say hello |
| `02-add-numbers.sh` | Add two numbers |
| `03-even-odd.sh` | Even or odd? |
| `04-bigger-number.sh` | Which number is bigger? |
| `05-age-check.sh` | Child, adult or senior |
| `06-count-to-ten.sh` | `for` loop from 1 to 10 |
| `07-times-table.sh` | Multiplication table |
| `08-countdown.sh` | `while` loop countdown |
| `09-menu.sh` | A small menu with `case` |
| `10-file-exists.sh` | Is it a file, a folder, or nothing? |
| `11-read-file.sh` | Print a file line by line, numbered |
| `12-count-file.sh` | Lines, words and characters of a file |
| `13-search-word.sh` | Find a word in a file |
| `14-sum-file.sh` | Add up the numbers in a file |
| `15-scores.sh` | Pass / fail, average and best score |
| `16-shopping-total.sh` | Total price from a CSV file |
| `17-uppercase-file.sh` | Make an uppercase copy of a file |
| `18-greet-everyone.sh` | Greet every name in a file |
| `19-make-folders.sh` | One folder per name (in `/tmp/classroom`) |
| `20-backup-file.sh` | Copy a file with today's date in the name |
| `21-count-files.sh` | Count files and folders |
| `22-longest-word.sh` | Longest word in a file |

## The data files
| File | Content |
|---|---|
| `data/names.txt` | one name per line |
| `data/numbers.txt` | one number per line |
| `data/scores.txt` | `name score` |
| `data/shopping.csv` | `item,quantity,price` |
| `data/story.txt` | a short text |

## Try changing them
- `03-even-odd.sh`: also say if the number is zero.
- `14-sum-file.sh`: also print the biggest number.
- `15-scores.sh`: change the pass mark to 12.
- `16-shopping-total.sh`: add a line to `shopping.csv` and run it again.
- `18-greet-everyone.sh`: greet in uppercase with `${name^^}`.

These scripts keep things simple on purpose. For safer versions (input checks,
`set -euo pipefail`, functions), see chapters 05–10 and `11-real-scripts`.
