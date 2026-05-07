#!/usr/bin/env bash
# cleanup-branches.sh
# Deletes local branches that have already been merged into main/master.
# Usage: ./cleanup-branches.sh [--dry-run]

set -e

DRY_RUN=false
[[ "$1" == "--dry-run" ]] && DRY_RUN=true

# Detect default branch
DEFAULT_BRANCH=$(git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | sed 's@^refs/remotes/origin/@@' || echo "main")

echo "Default branch: $DEFAULT_BRANCH"
echo "Fetching remote..."
git fetch --prune

MERGED=$(git branch --merged "$DEFAULT_BRANCH" | grep -v "^\*" | grep -v "$DEFAULT_BRANCH" | sed 's/^[[:space:]]*//')

if [ -z "$MERGED" ]; then
  echo "No merged branches to clean up."
  exit 0
fi

echo
echo "Branches to delete:"
echo "$MERGED" | while read -r branch; do
  echo "  - $branch"
done
echo

if $DRY_RUN; then
  echo "[dry-run] No branches deleted."
  exit 0
fi

read -rp "Delete these branches? [y/N] " confirm
if [[ "$confirm" =~ ^[Yy]$ ]]; then
  echo "$MERGED" | xargs git branch -d
  echo "Done."
else
  echo "Aborted."
fi
