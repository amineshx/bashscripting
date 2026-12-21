# Terminal shortcuts (slide 7)

Most of these come from **Readline**, the library Bash uses to read what you type.
`Ctrl+c`, `Ctrl+z`, `Ctrl+s` and `Ctrl+q` are handled by the **terminal** itself.

| Keys       |                       What it does                                       | Example situation                                               |
|------------|--------------------------------------------------------------------------|-----------------------------------------------------------------|
| `Ctrl+r`   | Search your history backward (press again for older hits)                | You typed a long `scp` command yesterday: `Ctrl+r` then `scp`   |
| `Ctrl+u`   | Delete from cursor to **start** of line                                  | You typed a password by mistake in plain text                   |
| `Ctrl+k`   | Delete from cursor to **end** of line                                    | Keep the command, drop the wrong arguments                      |
| `Ctrl+w`   | Delete the **word** before the cursor                                    | Fix the last argument only                                      |
| `Ctrl+l`   | Clear the screen (like `clear`)                                          | Screen is full of output                                        |
| `Ctrl+c`   | **Stop** the running command                                             | `ping google.com` runs forever                                  |
| `Ctrl+z`   | **Pause** the command. `fg` = bring it back, `bg` = run it in background | You opened `nano` and need the shell for a second               |
| `Ctrl+s` / `Ctrl+q` | Freeze output / unfreeze it                                     | Terminal "froze"? You probably pressed `Ctrl+s`: press `Ctrl+q` |

Bonus (also Readline): `Ctrl+a` = start of line, `Ctrl+e` = end of line,
`Alt+.` = paste the last argument of the previous command, `Tab` = autocomplete.

Try `Ctrl+z` yourself:

```bash
sleep 100      # runs...
# press Ctrl+z  -> [1]+  Stopped   sleep 100
jobs           # lists paused/background jobs
bg             # continue it in the background
fg             # bring it back to the front, then Ctrl+c to stop it
```
