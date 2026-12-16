#!/usr/bin/env bash
#
# Sets up the GitHub CLI from this repo:
#   1. links ~/.config/gh/config.yml (settings, aliases) to gh/config.yml
#   2. links ~/.local/bin/gh-stack-groh to bin/gh-stack-groh, the script behind
#      the alias `gh stack-groh`
#   3. installs the gh-stack extension if it is missing
#
# hosts.yml is left out on purpose: it belongs to the login and may contain a
# token. Run `gh auth login` first on a new machine.
#
# Requires gh and jq. ~/.local/bin must be on PATH (see .zshrc).
# Idempotent: safe to re-run. An existing config file is backed up.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }

link() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    info "Link already correct: $dest"
    return
  fi
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    local backup
    backup="$dest.bak-$(date +%Y%m%d%H%M%S)"
    info "Backing up $dest -> $backup"
    mv "$dest" "$backup"
  fi
  info "Linking $dest -> $src"
  ln -sfn "$src" "$dest"
}

link "$REPO_DIR/gh/config.yml" "$HOME/.config/gh/config.yml"
link "$REPO_DIR/bin/gh-stack-groh" "$HOME/.local/bin/gh-stack-groh"

if gh extension list | grep -q 'github/gh-stack'; then
  info "Extension already installed: gh-stack"
else
  info "Installing extension: gh-stack"
  gh extension install github/gh-stack
fi
