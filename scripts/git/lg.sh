#!/usr/bin/env bash
# lg.sh — Pretty, colorful git log
# Usage: ./lg.sh [git log options]

git log \
  --graph \
  --pretty=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(bold yellow)%d%C(reset)' \
  --abbrev-commit \
  --date=relative \
  "$@"
