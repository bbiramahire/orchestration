# Changelog

All notable changes to this project are recorded here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## Unreleased

### Added
- Rules for tasks and documents: concise, self-explanatory and standalone.
- `LICENSE` (MIT), `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md` and this changelog.
- Credit to Mitchell Hashimoto for the prompts behind the four agents.
- Windows and WSL support: `install.ps1` for Claude Code on Windows; `install.sh` on WSL
  also installs into the Windows profile (`--no-windows` to skip, `WIN_CLAUDE_HOME` to set it).
- `CLAUDE.md`: a Windows & WSL section, and subagent prompts name the platform and shell.
- Agents run commands on the platform and shell they are given.
- `.gitattributes` keeps LF line endings so scripts run from WSL on a Windows checkout.

### Changed
- apksim rule and README no longer assume a Mac.
- Testing tools: detailed e2e and apksim usage notes.
- Working approach: be bold, scope follows the goal. Commits: messages match the change, no phase branches, nothing half-built.

## 0.1.0 - 2026-12-25

### Added
- `CLAUDE.md`: the global rules.
- Agents: Simplifier, API Docs Pass, Commit Planner, Handoff Writer.
- `install.sh` and the README.
