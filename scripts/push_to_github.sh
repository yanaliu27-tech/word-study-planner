#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

BRANCH="$(git branch --show-current)"
if [[ -z "$BRANCH" ]]; then
  echo "No current Git branch found."
  exit 1
fi

REMOTE_URL="$(git remote get-url origin 2>/dev/null || true)"
if [[ -z "$REMOTE_URL" ]]; then
  echo "Missing Git remote named origin."
  exit 1
fi

git add -A

if ! git diff --cached --quiet; then
  MESSAGE="${1:-Update word study planner}"
  git commit -m "$MESSAGE"
fi

git push -u origin "$BRANCH"

echo "Pushed $BRANCH to $REMOTE_URL"
