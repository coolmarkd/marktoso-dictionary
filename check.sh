#!/bin/sh
# Validates marktoso.dic: first line must equal the entry count; no duplicate entries.
set -e
dic="$(dirname "$0")/marktoso.dic"
declared=$(head -n1 "$dic" | tr -d '\r')
actual=$(tail -n +2 "$dic" | grep -c .)
status=0
if [ "$declared" != "$actual" ]; then
  echo "count mismatch: header says $declared, found $actual entries"; status=1
fi
dups=$(tail -n +2 "$dic" | cut -d/ -f1 | sort | uniq -d)
if [ -n "$dups" ]; then echo "duplicate entries:"; echo "$dups"; status=1; fi
if grep -q "$(printf '\r')" "$dic"; then echo "CRLF line endings found"; status=1; fi
[ $status -eq 0 ] && echo "marktoso.dic OK ($actual entries)"
exit $status
