#!/usr/bin/env bash
# EN: Every preset: only comments, "option" and "option=value" lines, and no option twice.
# RU: Каждый набор: только комментарии, строки "option" и "option=value", и ни одного параметра дважды.
set -euo pipefail
cd "$(dirname "$0")/.."
bad=0; n=0
for f in presets/*.conf; do
  n=$((n + 1))
  if grep -nvE '^[[:space:]]*(#.*)?$|^[a-z0-9_]+(=.*)?$' "$f"; then echo "FAIL: $f has a line MangoHud would not read" >&2; bad=1; fi
  twice=$(grep -oE '^[a-z0-9_]+' "$f" | sort | uniq -d)
  if [ -n "$twice" ]; then echo "FAIL: $f sets twice: $twice" >&2; bad=1; fi
done
[ "$n" -gt 0 ] || { echo "FAIL: no presets" >&2; exit 1; }
[ "$bad" = 0 ] && echo "presets ok ($n files)"
