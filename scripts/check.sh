#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 J5 Studio & Ja5vii
f=CONTEXT_PACK.md
fail() { echo "FAIL: $1"; exit 1; }
[ -f "$f" ] || fail "$f not found"
n=$(awk 'END{print NR}' "$f")
[ "$n" -le 120 ] || fail "$n lines (max 120)"
grep -q 'SPDX-License-Identifier: Apache-2.0' "$f" || fail "missing SPDX header"
for i in 1 2 3 4 5; do
  grep -q "^## $i\. " "$f" || fail "missing section $i"
done
if [ "$1" = "--strict" ] && grep -v '^>' "$f" | grep -q PENDING; then
  fail "PENDING fields remain"
fi
echo "OK: $n lines"
