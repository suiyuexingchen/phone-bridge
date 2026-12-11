#!/bin/bash
# 电脑侧同步：拉取手机写入的 outbox/shared，推送 inbox/shared 的本地改动
set -e
cd "$(dirname "$0")/.."
REMOTE="${BRIDGE_REMOTE:-origin}"
BRANCH="${BRIDGE_BRANCH:-master}"

git pull --rebase --autostash "$REMOTE" "$BRANCH"
git add -A inbox shared outbox 2>/dev/null || true
if ! git diff --cached --quiet; then
  git commit -m "sync $(date -Is)" --no-verify
  git push "$REMOTE" "$BRANCH"
  echo "pushed"
else
  echo "nothing to push"
fi
