#!/usr/bin/env bash
# undo.sh — Undo the last commit, keeping changes staged
# Usage: ./undo.sh [--hard]
#   --hard: discard changes entirely (cannot be recovered)

set -e

if [[ "$1" == "--hard" ]]; then
  read -rp "This will permanently discard your last commit and all its changes. Continue? [y/N] " confirm
  if [[ "$confirm" =~ ^[Yy]$ ]]; then
    git reset --hard HEAD~1
    echo "Hard reset done. Changes discarded."
  else
    echo "Aborted."
  fi
else
  git reset --soft HEAD~1
  echo "Last commit undone. Changes are staged and ready to re-commit."
fi
