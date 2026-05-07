#!/usr/bin/env bash
# shell.sh — Open an interactive shell in a running container
# Usage: ./shell.sh [container-name-or-id] [shell]
#   shell defaults to: bash, falls back to sh

set -e

CONTAINER="$1"
SHELL_CMD="${2:-}"

# If no container specified, let the user pick from running ones
if [ -z "$CONTAINER" ]; then
  echo "Running containers:"
  docker ps --format "  {{.Names}}\t{{.Image}}\t{{.Status}}"
  echo
  read -rp "Enter container name or ID: " CONTAINER
fi

# Try bash first, fall back to sh
if [ -z "$SHELL_CMD" ]; then
  if docker exec "$CONTAINER" which bash &>/dev/null; then
    SHELL_CMD="bash"
  else
    SHELL_CMD="sh"
  fi
fi

echo "Opening $SHELL_CMD in container: $CONTAINER"
docker exec -it "$CONTAINER" "$SHELL_CMD"
