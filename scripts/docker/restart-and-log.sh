#!/usr/bin/env bash
# restart-and-log.sh — Restart a container and immediately follow its logs
# Usage: ./restart-and-log.sh <container-name-or-id>

set -e

CONTAINER="${1:?Usage: $0 <container-name-or-id>}"

echo "Restarting $CONTAINER..."
docker restart "$CONTAINER"

echo "Following logs (Ctrl+C to stop)..."
sleep 0.5
docker logs -f --tail=50 "$CONTAINER"
