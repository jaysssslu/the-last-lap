#!/usr/bin/env bash
set -euo pipefail

# 用法：在 make.fun kit 目录下运行，把下面两个变量换成你的实际路径
# KIT_DIR="/path/to/kit"
# REPO_DIR="/path/to/the-last-lap"
# OUT_FILE="/path/to/the-last-lap/transcripts.tar.gz"

KIT_DIR="${KIT_DIR:?set KIT_DIR to the make.fun kit directory}"
REPO_DIR="${REPO_DIR:?set REPO_DIR to your game repo}"
OUT_FILE="${OUT_FILE:-$REPO_DIR/transcripts.tar.gz}"

cd "$KIT_DIR"

# 精确打包：只收集与仓库相关的会话，不做全量 discover
node cli/makefun.mjs bundle \
  --repo "$REPO_DIR" \
  --out "$OUT_FILE" \
  --no-discover

echo "Bundle written to $OUT_FILE"
ls -lh "$OUT_FILE"

# 自检：确认 bundle 里有 usage 行
TMP=$(mktemp -d)
tar -xzf "$OUT_FILE" -C "$TMP"
USAGE_COUNT=$(grep -rl '"usage"' "$TMP" 2>/dev/null | xargs -r grep -h '"usage"' | grep -v '"usage":null' | grep -v '"usage":{}' | wc -l || true)
echo "Non-empty usage rows found: $USAGE_COUNT"
rm -rf "$TMP"

if [ "$USAGE_COUNT" -lt 1 ]; then
  echo "WARNING: no non-empty usage rows. Do not submit until the agent run is finished and bundle is rebuilt." >&2
  exit 2
fi
