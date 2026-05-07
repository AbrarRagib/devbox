#!/usr/bin/env bash
# watch-run.sh — Watch a file for changes and re-run a command
# Usage: ./watch-run.sh <file-or-dir> <command>
#
# Example:
#   ./watch-run.sh src/ "npm test"
#   ./watch-run.sh config.yaml "docker-compose up -d"

set -e

TARGET="${1:?Usage: $0 <file-or-dir> <command>}"
shift
CMD="$*"

if [ -z "$CMD" ]; then
  echo "Error: command required."
  echo "Usage: $0 <file-or-dir> <command>"
  exit 1
fi

# Use inotifywait (Linux) or fswatch (macOS)
if command -v inotifywait &>/dev/null; then
  echo "Watching '$TARGET' (inotifywait). Press Ctrl+C to stop."
  echo
  while inotifywait -e modify,create,delete,move -r "$TARGET" 2>/dev/null; do
    echo
    echo "[$(date +%H:%M:%S)] Change detected → running: $CMD"
    echo
    eval "$CMD" || true
  done

elif command -v fswatch &>/dev/null; then
  echo "Watching '$TARGET' (fswatch). Press Ctrl+C to stop."
  echo
  fswatch -o "$TARGET" | while read -r; do
    echo
    echo "[$(date +%H:%M:%S)] Change detected → running: $CMD"
    echo
    eval "$CMD" || true
  done

else
  echo "Error: install inotify-tools (Linux) or fswatch (macOS) to use this script."
  echo "  Linux:  sudo apt install inotify-tools"
  echo "  macOS:  brew install fswatch"
  exit 1
fi
