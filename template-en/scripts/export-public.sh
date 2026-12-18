#!/usr/bin/env bash
# Export the public-safe content to a target directory, following the public-manifest.txt allowlist.
# Usage: bash scripts/export-public.sh <output-dir>
set -euo pipefail

OUT="${1:?Usage: bash scripts/export-public.sh <output-dir>}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MANIFEST="$ROOT/public-manifest.txt"

mkdir -p "$OUT"
# Empty the output directory (keep .git so you can re-export to the same public repo)
find "$OUT" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +

while IFS= read -r line || [ -n "$line" ]; do
  path="$(echo "$line" | sed 's/#.*//' | xargs)"
  [ -z "$path" ] && continue
  if [ -e "$ROOT/$path" ]; then
    mkdir -p "$OUT/$(dirname "$path")"
    cp -R "$ROOT/$path" "$OUT/$path"
    echo "✓ $path"
  else
    echo "⚠ Skipped (not found): $path"
  fi
done < "$MANIFEST"

# Trimmed architecture doc
if [ -f "$OUT/docs/ARCHITECTURE.public.md" ]; then
  mv "$OUT/docs/ARCHITECTURE.public.md" "$OUT/ARCHITECTURE.md"
fi

# Safety check: fail if anything looks like a secret or a private file
if grep -RInE "(api[_-]?key|secret|password|token)\s*[:=]\s*['\"][^'\"]{8,}" "$OUT" --exclude-dir=.git; then
  echo "✗ Possible secret found. Export aborted. Check the files listed above." >&2
  exit 1
fi
for bad in .env ai/sessions apps/api; do
  if [ -e "$OUT/$bad" ]; then echo "✗ Private path was exported: $bad" >&2; exit 1; fi
done

echo "Export complete → $OUT"
