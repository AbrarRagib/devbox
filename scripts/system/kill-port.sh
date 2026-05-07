#!/usr/bin/env bash
# kill-port.sh — Kill whatever process is listening on a given port
# Usage: ./kill-port.sh <port>
#
# Works on macOS and Linux.

set -e

PORT="${1:?Usage: $0 <port>}"

if ! [[ "$PORT" =~ ^[0-9]+$ ]]; then
  echo "Error: port must be a number."
  exit 1
fi

echo "Looking for process on port $PORT..."

if [[ "$OSTYPE" == "darwin"* ]]; then
  PID=$(lsof -ti tcp:"$PORT" 2>/dev/null || true)
else
  PID=$(fuser "$PORT"/tcp 2>/dev/null || true)
fi

if [ -z "$PID" ]; then
  echo "No process found on port $PORT."
  exit 0
fi

echo "Found PID(s): $PID"

for pid in $PID; do
  NAME=$(ps -p "$pid" -o comm= 2>/dev/null || echo "unknown")
  echo "Killing $NAME (PID $pid)..."
  kill -9 "$pid"
done

echo "Done. Port $PORT is now free."
