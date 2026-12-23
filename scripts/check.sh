#!/bin/sh
# SPDX-License-Identifier: Apache-2.0
# Copyright 2026 J5 Studio & Ja5vii
f=CONTEXT_PACK.md
fail() { echo "FALLO: $1"; exit 1; }
[ -f "$f" ] || fail "no existe $f"
n=$(awk 'END{print NR}' "$f")
[ "$n" -le 120 ] || fail "$n líneas (máximo 120)"
grep -q 'SPDX-License-Identifier: Apache-2.0' "$f" || fail "falta cabecera SPDX"
for i in 1 2 3 4 5; do
  grep -q "^## $i\. " "$f" || fail "falta la sección $i"
done
if [ "$1" = "--strict" ] && grep -v '^>' "$f" | grep -q PENDIENTE; then
  fail "quedan campos PENDIENTE"
fi
echo "OK: $n líneas"
