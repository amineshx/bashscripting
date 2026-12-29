#!/bin/bash
# PW9 – 1a: the unsafe deploy (echo instead of rm!). cd fails, the script goes on.
app_dir=/var/www/myapp-missing
cd "$app_dir"
echo "Would run: rm -rf $(pwd)/*"
echo "Deploy finished"          # lies: and exit status is 0
