#!/bin/bash
# =============================================================================
# 07-pipes-heredoc.sh  —  Slide 30: pipes, here-documents, here-strings
# =============================================================================
#
#  cmd1 | cmd2      stdout of cmd1 -> stdin of cmd2. Each command does ONE job.
#  cmd1 |& cmd2     stdout AND stderr (Bash 4+) = cmd1 2>&1 | cmd2
#
#  cmd <<< "text"   HERE-STRING: send one string as stdin.
#                   USE: feed a variable to read / a command that reads stdin.
#
#  cmd <<EOF        HERE-DOCUMENT: send several lines as stdin, until a line
#  ...                             that contains only EOF (any word works).
#  EOF               - $var and $(cmd) ARE expanded inside.
#                    USE: write config files, multi-line messages, SQL.
#  cmd <<'EOF'      quoted delimiter -> NOTHING expanded ($ stays as written).
#                    USE: text that contains $ for someone else (PHP, scripts).
#  cmd <<-EOF       strips leading TABS (not spaces) -> lets you indent the
#                    here-doc inside if/for blocks.
# =============================================================================

echo "=== a pipeline: login shells per user ==="
# cut -d: -f7  : 7th field of each line, fields separated by ":"
# sort         : group identical lines together (uniq needs that)
# uniq -c      : collapse duplicates and COUNT them
# sort -rn     : sort by number (-n), biggest first (-r)
cut -d: -f7 /etc/passwd | sort | uniq -c | sort -rn

echo "=== |& also passes stderr ==="
ls /etc/hostname /nope |& tr 'a-z' 'A-Z'     # BOTH lines uppercased

echo "=== here-string ==="
read -r host ip <<< "web1 203.0.113.10"
echo "host=$host ip=$ip"
wc -w <<< "how many words are here"          # 5

echo "=== here-document (expanded) ==="
server="web1.example.com"
conf=$(mktemp)
cat > "$conf" <<EOF
host=$server
port=8080
created=$(date +%F)
EOF
cat "$conf"

echo "=== here-document (quoted: nothing expanded) ==="
cat <<'EOF'
<?php echo $user; ?>      <- the $user is kept for PHP
Total: $(not run)
EOF

echo "=== <<- strips leading TABS, handy inside blocks ==="
if true; then
	cat <<-EOF
	this line was indented with a tab in the script,
	but prints without it.
	EOF
fi

rm -f "$conf"
