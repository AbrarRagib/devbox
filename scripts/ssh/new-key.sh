#!/usr/bin/env bash
# new-key.sh — Generate a new SSH key with best-practice settings (Ed25519)
# Usage: ./new-key.sh <email> [key-name]
#
# Example:
#   ./new-key.sh you@example.com
#   ./new-key.sh you@example.com work-github

set -e

EMAIL="${1:?Usage: $0 <email> [key-name]}"
KEY_NAME="${2:-id_ed25519_$(date +%Y%m%d)}"
KEY_PATH="$HOME/.ssh/$KEY_NAME"

if [ -f "$KEY_PATH" ]; then
  echo "Error: $KEY_PATH already exists. Choose a different name."
  exit 1
fi

echo "Generating Ed25519 key..."
ssh-keygen -t ed25519 -C "$EMAIL" -f "$KEY_PATH"

echo
echo "Adding key to ssh-agent..."
eval "$(ssh-agent -s)" &>/dev/null
ssh-add "$KEY_PATH"

echo
echo "Your public key (add this to GitHub/GitLab/server):"
echo
cat "${KEY_PATH}.pub"
echo
echo "Public key copied to clipboard? Run:"
if [[ "$OSTYPE" == "darwin"* ]]; then
  echo "  pbcopy < ${KEY_PATH}.pub"
else
  echo "  xclip -sel clip < ${KEY_PATH}.pub"
  echo "  # or: cat ${KEY_PATH}.pub | xsel --clipboard"
fi
