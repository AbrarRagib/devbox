#!/usr/bin/env bash
# add-host.sh — Add a host entry to ~/.ssh/config
# Usage: ./add-host.sh <alias> <user@host-or-ip> [identity-file]
#
# Example:
#   ./add-host.sh myserver deploy@192.168.1.10
#   ./add-host.sh github-work git@github.com ~/.ssh/id_ed25519_work

set -e

ALIAS="${1:?Usage: $0 <alias> <user@host> [identity-file]}"
USERHOST="${2:?Usage: $0 <alias> <user@host> [identity-file]}"
IDENTITY="${3:-}"

USER=$(echo "$USERHOST" | cut -d@ -f1)
HOST=$(echo "$USERHOST" | cut -d@ -f2)

SSH_CONFIG="$HOME/.ssh/config"
mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"
touch "$SSH_CONFIG"
chmod 600 "$SSH_CONFIG"

# Check if alias already exists
if grep -q "Host $ALIAS$" "$SSH_CONFIG" 2>/dev/null; then
  echo "Error: Host alias '$ALIAS' already exists in $SSH_CONFIG"
  exit 1
fi

# Append the new entry
{
  echo ""
  echo "Host $ALIAS"
  echo "    HostName $HOST"
  echo "    User $USER"
  if [ -n "$IDENTITY" ]; then
    echo "    IdentityFile $IDENTITY"
  fi
  echo "    ServerAliveInterval 60"
  echo "    ServerAliveCountMax 3"
} >> "$SSH_CONFIG"

echo "Added to $SSH_CONFIG:"
echo
echo "  Host $ALIAS"
echo "      HostName $HOST"
echo "      User $USER"
[ -n "$IDENTITY" ] && echo "      IdentityFile $IDENTITY"
echo
echo "Connect with:  ssh $ALIAS"
