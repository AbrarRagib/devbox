#!/usr/bin/env bash
# disk-cleanup.sh — Find and help you free disk space
# Usage: ./disk-cleanup.sh

set -e

HR="────────────────────────────────────────"

echo "$HR"
echo "  Disk space overview"
echo "$HR"
df -h | grep -v tmpfs | grep -v udev

echo
echo "$HR"
echo "  Top 10 largest directories in home"
echo "$HR"
du -sh "$HOME"/*/  2>/dev/null | sort -rh | head -10

echo
echo "$HR"
echo "  Common junk to clean up"
echo "$HR"

# Node modules
NM_COUNT=$(find "$HOME" -name "node_modules" -type d -prune 2>/dev/null | wc -l | tr -d ' ')
NM_SIZE=$(find "$HOME" -name "node_modules" -type d -prune -exec du -sh {} + 2>/dev/null | awk '{sum += $1} END {print sum "M"}' || echo "?")
echo "  node_modules folders: $NM_COUNT (~${NM_SIZE})"

# Docker
if command -v docker &>/dev/null; then
  echo
  echo "  Docker disk usage:"
  docker system df 2>/dev/null || echo "  (Docker not running)"
fi

# Homebrew
if command -v brew &>/dev/null; then
  echo
  echo "  Homebrew caches (run 'brew cleanup' to remove):"
  du -sh "$(brew --cache)" 2>/dev/null || true
fi

echo
echo "$HR"
echo "  Suggested actions:"
echo "$HR"
echo "  rm -rf path/to/unused/node_modules"
echo "  docker system prune -af --volumes"
echo "  brew cleanup"
echo "  pip cache purge"
echo "  npm cache clean --force"
