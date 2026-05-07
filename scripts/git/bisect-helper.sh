#!/usr/bin/env bash
# bisect-helper.sh — Automate git bisect to find a bug-introducing commit
# Usage: ./bisect-helper.sh <good-tag-or-commit> <bad-tag-or-commit> <test-command>
#
# Example:
#   ./bisect-helper.sh v1.0.0 HEAD "npm test"
#   ./bisect-helper.sh abc123 HEAD "./check.sh"

set -e

GOOD="$1"
BAD="$2"
TEST_CMD="$3"

if [[ -z "$GOOD" || -z "$BAD" || -z "$TEST_CMD" ]]; then
  echo "Usage: $0 <good> <bad> <test-command>"
  echo "  good        — commit/tag where bug did NOT exist"
  echo "  bad         — commit/tag where bug exists (usually HEAD)"
  echo "  test-command — shell command that exits 0 if good, non-zero if bad"
  exit 1
fi

echo "Starting bisect between $GOOD (good) and $BAD (bad)"
echo "Test command: $TEST_CMD"
echo

git bisect start
git bisect good "$GOOD"
git bisect bad  "$BAD"
git bisect run bash -c "$TEST_CMD"
git bisect reset

echo
echo "Bisect complete. The culprit commit is shown above."
