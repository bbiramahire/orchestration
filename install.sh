#!/usr/bin/env bash
# Installs the rules and agents into ~/.claude. An existing CLAUDE.md is kept as CLAUDE.md.bak.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd -P)"
dest="${CLAUDE_HOME:-$HOME/.claude}"
mkdir -p "$dest/agents/orchestration"
if [ -f "$dest/CLAUDE.md" ] && ! cmp -s "$here/CLAUDE.md" "$dest/CLAUDE.md"; then
  cp "$dest/CLAUDE.md" "$dest/CLAUDE.md.bak"
  echo "kept your rules as $dest/CLAUDE.md.bak"
fi
cp "$here/CLAUDE.md" "$dest/CLAUDE.md"
cp "$here"/agents/*.md "$dest/agents/orchestration/"
echo "installed rules and $(ls "$here"/agents/*.md | wc -l | tr -d ' ') agents into $dest"
