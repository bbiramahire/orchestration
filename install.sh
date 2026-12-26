#!/usr/bin/env bash
# Installs the rules and agents into ~/.claude. An existing CLAUDE.md is kept as CLAUDE.md.bak.
# On WSL it also installs into the Windows profile, so Claude Code on both sides gets them.
# Usage: ./install.sh [--no-windows]
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd -P)"
with_windows=1
for arg in "$@"; do
  case "$arg" in
    --no-windows) with_windows=0 ;;
    *) echo "unknown option: $arg (usage: ./install.sh [--no-windows])" >&2; exit 2 ;;
  esac
done

install_into() {
  local dest="$1"
  mkdir -p "$dest/agents/orchestration"
  if [ -f "$dest/CLAUDE.md" ] && ! cmp -s "$here/CLAUDE.md" "$dest/CLAUDE.md"; then
    cp "$dest/CLAUDE.md" "$dest/CLAUDE.md.bak"
    echo "kept your rules as $dest/CLAUDE.md.bak"
  fi
  cp "$here/CLAUDE.md" "$dest/CLAUDE.md"
  cp "$here"/agents/*.md "$dest/agents/orchestration/"
  echo "installed rules and $(ls "$here"/agents/*.md | wc -l | tr -d ' ') agents into $dest"
}

# Windows home as a WSL path: WIN_CLAUDE_HOME wins, then Windows interop, else nothing.
windows_claude_home() {
  if [ -n "${WIN_CLAUDE_HOME:-}" ]; then echo "$WIN_CLAUDE_HOME"; return; fi
  local profile
  profile="$(cmd.exe /d /c 'echo %USERPROFILE%' 2>/dev/null | tr -d '\r')" || true
  if [ -z "$profile" ] || [ "$profile" = "%USERPROFILE%" ]; then
    profile="$(powershell.exe -NoProfile -Command '$env:USERPROFILE' 2>/dev/null | tr -d '\r')" || true
  fi
  [ -n "$profile" ] || return 1
  echo "$(wslpath -u "$profile")/.claude"
}

install_into "${CLAUDE_HOME:-$HOME/.claude}"

if [ "$with_windows" = 1 ] && grep -qi microsoft /proc/sys/kernel/osrelease 2>/dev/null; then
  win_home="$(windows_claude_home || true)"
  if [ -n "$win_home" ]; then
    install_into "$win_home"
  else
    echo "WSL: could not find your Windows profile (Windows interop may be off)." >&2
    echo "  Re-run with WIN_CLAUDE_HOME=/mnt/c/Users/<you>/.claude, or run install.ps1 from Windows." >&2
  fi
fi
