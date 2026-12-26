# Installs the rules and agents into %USERPROFILE%\.claude for Claude Code on Windows.
# An existing CLAUDE.md is kept as CLAUDE.md.bak. For WSL, run install.sh inside WSL.
# Usage: powershell -ExecutionPolicy Bypass -File .\install.ps1
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$dest = if ($env:CLAUDE_HOME) { $env:CLAUDE_HOME } else { Join-Path $env:USERPROFILE '.claude' }
$agentsDest = Join-Path $dest 'agents\orchestration'
New-Item -ItemType Directory -Force -Path $agentsDest | Out-Null

$rules = Join-Path $here 'CLAUDE.md'
$current = Join-Path $dest 'CLAUDE.md'
if ((Test-Path $current) -and ((Get-FileHash $current).Hash -ne (Get-FileHash $rules).Hash)) {
  Copy-Item $current (Join-Path $dest 'CLAUDE.md.bak') -Force
  Write-Host "kept your rules as $dest\CLAUDE.md.bak"
}
Copy-Item $rules $current -Force
$agents = Get-ChildItem (Join-Path $here 'agents') -Filter '*.md'
$agents | Copy-Item -Destination $agentsDest -Force
Write-Host "installed rules and $($agents.Count) agents into $dest"
