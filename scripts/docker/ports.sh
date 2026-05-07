#!/usr/bin/env bash
# ports.sh — List all running containers with their exposed port mappings
# Usage: ./ports.sh

echo "Container port mappings:"
echo

docker ps --format "table {{.Names}}\t{{.Image}}\t{{.Ports}}" | \
  awk 'NR==1{print; next} $3 != "" {print}' | \
  column -t

echo
echo "All running containers (including those with no ports):"
docker ps --format "  {{.Names}} ({{.Image}})"
