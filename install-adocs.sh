#!/usr/bin/env bash
#
# Links ~/.local/bin/adocs to bin/adocs of this repo, so the docs snapshot
# command runs from any shell. ~/.local/bin must be on PATH (see .zshrc).
#
# Idempotent: safe to re-run.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$REPO_DIR/bin/adocs"
DEST="$HOME/.local/bin/adocs"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }

mkdir -p "$(dirname "$DEST")"
if [ -L "$DEST" ] && [ "$(readlink "$DEST")" = "$SRC" ]; then
  info "Link already correct: $DEST"
else
  info "Linking $DEST -> $SRC"
  ln -sfn "$SRC" "$DEST"
fi
