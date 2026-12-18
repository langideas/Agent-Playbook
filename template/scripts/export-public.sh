#!/usr/bin/env bash
# 按 public-manifest.txt 白名单，把可公开内容导出到目标目录。
# 用法：bash scripts/export-public.sh <输出目录>
set -euo pipefail

OUT="${1:?用法: bash scripts/export-public.sh <输出目录>}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MANIFEST="$ROOT/public-manifest.txt"

mkdir -p "$OUT"
# 清空输出目录（保留 .git，方便重复导出到同一个公开仓）
find "$OUT" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +

while IFS= read -r line || [ -n "$line" ]; do
  path="$(echo "$line" | sed 's/#.*//' | xargs)"
  [ -z "$path" ] && continue
  if [ -e "$ROOT/$path" ]; then
    mkdir -p "$OUT/$(dirname "$path")"
    cp -R "$ROOT/$path" "$OUT/$path"
    echo "✓ $path"
  else
    echo "⚠ 跳过（不存在）: $path"
  fi
done < "$MANIFEST"

# 删减版架构文档
if [ -f "$OUT/docs/ARCHITECTURE.public.md" ]; then
  mv "$OUT/docs/ARCHITECTURE.public.md" "$OUT/ARCHITECTURE.md"
fi

# 安全检查：发现疑似密钥或私密文件就失败
if grep -RInE "(api[_-]?key|secret|password|token)\s*[:=]\s*['\"][^'\"]{8,}" "$OUT" --exclude-dir=.git; then
  echo "✗ 发现疑似密钥，已中止。请检查上面的文件。" >&2
  exit 1
fi
for bad in .env ai/sessions apps/api; do
  if [ -e "$OUT/$bad" ]; then echo "✗ 私密路径被导出: $bad" >&2; exit 1; fi
done

echo "导出完成 → $OUT"
