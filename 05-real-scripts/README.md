# 05 · Real scripts

Complete, commented tools that combine everything from slides 1–32.
Each has a usage block at the top and handles bad input.

|       Script      |                     What it does                        |               Main concepts                            |
|-------------------|---------------------------------------------------------|--------------------------------------------------------|
| `backup.sh`       | Timestamped `.tar.gz` of a folder, with a log           | args check, `${x:-def}`, `${x:+alt}`, `tee -a`, stderr |
| `bulk-rename.sh`  | Spaces → `_`, lowercase extensions, prefix, **dry run** | option parsing + `shift`, `${f// /_}`, `${ext,,}`      |
| `sysinfo.sh`      | One-screen system report, optionally saved              | `$(cmd)`, `read` splitting, `printf`, `tee`            |
| `receipt-calc.sh` | Receipt with a computed total from CSV lines            | `IFS=, read`, integer math in cents, `< file`          |
| `gen-config.sh`   | Generates a web-server config                           | `${VAR:?}`, here-doc expanded **and** quoted           |
| `path-info.sh`    | Folder / name / stem / ext table for paths              | `# ## % %%`, `"$@"` or stdin                           |

Try them:

```bash
./backup.sh ../01-first-script /tmp/backups
./bulk-rename.sh -h
./sysinfo.sh
./receipt-calc.sh
DOMAIN=shx.dev SSL=1 ./gen-config.sh -
./path-info.sh /etc/ssh/sshd_config ~/a/report.final.tar.gz .bashrc
```

Some of these use `if`, `case`, `while` and `local`. The course covers those
in blocks 05 and 06; the comments explain each line where they appear.
