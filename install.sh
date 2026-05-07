#!/usr/bin/env bash
# install.sh — Symlinks dotfiles into your home directory
# Backs up any existing files before overwriting.

set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/dotfiles" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d_%H%M%S)"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()    { echo -e "${GREEN}[info]${NC} $1"; }
warning() { echo -e "${YELLOW}[warn]${NC} $1"; }
error()   { echo -e "${RED}[error]${NC} $1"; }

dotfiles=(
  ".gitconfig"
  ".zshrc"
  ".vimrc"
)

info "Installing dotfiles from: $DOTFILES_DIR"
info "Backups will be saved to: $BACKUP_DIR"
echo

mkdir -p "$BACKUP_DIR"

for file in "${dotfiles[@]}"; do
  src="$DOTFILES_DIR/$file"
  dest="$HOME/$file"

  if [ ! -f "$src" ]; then
    warning "Source not found, skipping: $src"
    continue
  fi

  if [ -f "$dest" ] || [ -L "$dest" ]; then
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      info "Already linked: $file"
      continue
    fi
    cp "$dest" "$BACKUP_DIR/$file"
    warning "Backed up existing $file to $BACKUP_DIR/$file"
    rm "$dest"
  fi

  ln -s "$src" "$dest"
  info "Linked: $file → $dest"
done

echo
info "Done! Restart your shell or run: source ~/.zshrc"
