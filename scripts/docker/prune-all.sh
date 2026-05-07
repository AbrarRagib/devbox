#!/usr/bin/env bash
# prune-all.sh — Remove ALL unused Docker resources to free disk space
# Usage: ./prune-all.sh [--force]

set -e

FORCE=false
[[ "$1" == "--force" ]] && FORCE=true

echo "This will remove:"
echo "  - Stopped containers"
echo "  - Unused networks"
echo "  - Dangling images"
echo "  - Unused volumes"
echo "  - Build cache"
echo

if ! $FORCE; then
  read -rp "Continue? [y/N] " confirm
  [[ "$confirm" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 0; }
fi

echo "Removing stopped containers..."
docker container prune -f

echo "Removing unused networks..."
docker network prune -f

echo "Removing dangling images..."
docker image prune -f

echo "Removing unused volumes..."
docker volume prune -f

echo "Clearing build cache..."
docker builder prune -f

echo
echo "Done! Disk space reclaimed:"
docker system df
