#!/bin/bash
for file in key.txt password.txt token.txt; do
perms=$(stat -c %a "$file")
if [ "$perms" != "600" ]; then
echo "warning: $file has $perms, must be 600"
else
echo "$file: ok"
fi
done
