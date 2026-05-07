#!/usr/bin/env bash
# top-processes.sh — Show top CPU and memory consuming processes
# Usage: ./top-processes.sh [--cpu | --mem] [--count N]

set -e

MODE="cpu"
COUNT=10

while [[ $# -gt 0 ]]; do
  case "$1" in
    --cpu)   MODE="cpu" ; shift ;;
    --mem)   MODE="mem" ; shift ;;
    --count) COUNT="$2" ; shift 2 ;;
    *) echo "Usage: $0 [--cpu | --mem] [--count N]"; exit 1 ;;
  esac
done

echo "Top $COUNT processes by ${MODE^^} usage:"
echo

if [[ "$MODE" == "cpu" ]]; then
  ps aux --sort=-%cpu | head -n $((COUNT + 1)) | \
    awk 'NR==1{printf "%-8s %-6s %-6s %s\n","USER","PID","%CPU","COMMAND"} NR>1{printf "%-8s %-6s %-6s %s\n",$1,$2,$3,$11}'
else
  ps aux --sort=-%mem | head -n $((COUNT + 1)) | \
    awk 'NR==1{printf "%-8s %-6s %-6s %s\n","USER","PID","%MEM","COMMAND"} NR>1{printf "%-8s %-6s %-6s %s\n",$1,$2,$4,$11}'
fi
