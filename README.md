<p align="center">
  <img src="./.github/assets/banner.svg" alt="orchestration: one main agent commits, two helpers at most" width="100%" />
</p>

<p align="center">
  <img alt="Claude Code" src="https://img.shields.io/badge/Claude%20Code-rules%20%2B%20agents-d97757.svg?style=for-the-badge&labelColor=000000" />
  <img alt="Agents: 4" src="https://img.shields.io/badge/agents-4-green.svg?style=for-the-badge&labelColor=000000" />
  <a href="./LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-green.svg?style=for-the-badge&labelColor=000000" /></a>
  <img alt="Subagents: 2 at most" src="https://img.shields.io/badge/subagents-2%20at%20most-blue.svg?style=for-the-badge&labelColor=000000" />
</p>

# orchestration

How I run [Claude Code](https://claude.com/claude-code) on real projects: one set of
rules, one main agent that owns the git history, and a few small agents that each do
one pass well.

```text
main agent ── plans, reviews, commits, pushes, merges
   ├── implementer A   (edits the working tree, reports)
   └── implementer B   (edits the working tree, reports)

then, on the finished diff:
   Simplifier → API Docs Pass → one review → Commit Planner → main agent commits
```

## The idea

Subagents are fast and they drift. Given the keys, they commit half-finished
work, stack reviewers on reviewers and burn a day's usage in an hour. So the
rules are short:

- **Only the main agent commits.** Subagents leave their changes in the working
  tree and report. Every subagent prompt says so.
- **Two subagents at most**, on pieces that are truly independent.
- **One review per change.** One gate run at the end, not after every step.
- **Quality over speed.** Understand the problem first; ask when under 96% sure.
- **Alert before any deploy**, to any environment, and wait.

The full text is in [`CLAUDE.md`](./CLAUDE.md). It is the file I use, unedited.

## Quick start

macOS, Linux or WSL:

```bash
git clone https://github.com/bbiramahire/orchestration.git
cd orchestration
./install.sh
```

Windows (PowerShell), for Claude Code running natively on Windows:

```powershell
git clone https://github.com/bbiramahire/orchestration.git
cd orchestration
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Both copy `CLAUDE.md` to your Claude Code home (`~/.claude`, or `%USERPROFILE%\.claude`
on Windows; your own is kept as `CLAUDE.md.bak`) and the agents to
`agents/orchestration/` under it. Set `CLAUDE_HOME` to install somewhere else. Start a
new Claude Code session to pick them up.

On WSL, Claude Code in WSL and Claude Code on Windows read different homes, so
`install.sh` fills both: the Linux `~/.claude` and your Windows profile's `.claude`.
Pass `--no-windows` to skip the Windows side. If Windows interop is off, it says so;
set `WIN_CLAUDE_HOME=/mnt/c/Users/<you>/.claude` or run `install.ps1` from Windows.
Clone into the Linux filesystem (`~/`), not `/mnt/c`.

Prefer to pick and choose? Copy any file from [`agents/`](./agents) into
`~/.claude/agents/`, or paste the sections of `CLAUDE.md` you want into yours.

## Agents

Each one is a single pass over work that already runs. None of them commits.
The prompts behind them are [Mitchell Hashimoto](https://github.com/mitchellh)'s; I turned
them into agents and added the no-commit rule.

| Agent | When | What it does |
|---|---|---|
| [`Simplifier`](./agents/simplifier.md) | The change works | Finds simplifications that leave net less code: overdefensive checks, over-general functions, one-use helpers, tests that add nothing. Says so when there are none. |
| [`API Docs Pass`](./agents/api-docs-pass.md) | Before review | Documents the diff inline as if it were public developer documentation, and makes new names idiomatic for the language. |
| [`Commit Planner`](./agents/commit-planner.md) | Before committing a large change | Plans incremental, reviewable commits: nothing too small, no mega commit. The main agent makes them. |
| [`Handoff Writer`](./agents/handoff-writer.md) | Passing work on | Writes a markdown handoff prompt for another capable, trusted agent, without burying it in warnings. |

## What is in the rules

| Section | In short |
|---|---|
| Hard rules | Never re-add what I removed. Unsigned commits, no attribution lines. No worktrees. No reading secrets. pnpm only. Alert before deploys. |
| Working approach | Understand first. Fix bad code when you see it. Be bold: scope follows the goal, not headcount. Clean, DRY, modular. Log where it helps. |
| Engineering principles | Deal with the mess. Let different things be different. UUIDs. Delay serialization. Look at things. Never name something `end`. Mark danger loudly. |
| Windows and WSL | Check the platform first. Linux tools and the Linux filesystem in WSL; Git Bash or PowerShell on Windows; never mix the two on one tree. |
| Comments | Short, plain, only where the why is not obvious. |
| Commits and PRs | Describe the change, not the scenario. Messages match the commit exactly; every commit complete on its own. |
| Stacked PRs | Open every PR in the stack at once; rebase downstream on review feedback. |
| Tasks and documents | Tickets, PDFs and slides are concise, self-explanatory and standalone: a reader with no other context can act on them. |
| Subagents and usage | Specialised agents, cheaper models for mechanical work, tight prompts, one review. |

## What I use with it

| For | Tool |
|---|---|
| Process skills (plans, debugging, TDD) | [superpowers](https://github.com/obra/superpowers) |
| Interface work | the `frontend-design` plugin from the official Claude Code marketplace |
| Language servers | `rust-analyzer-lsp`, `gopls-lsp` |
| Specialised agents | [The Agency](https://github.com/msitarzewski/agency-agents) |
| End-to-end tests | [e2e](https://github.com/e2e-inc/e2e) |
| Android APKs on macOS, Linux, WSL2 and in CI | [apksim](https://github.com/aglose/apksim) |
| Stacked PRs | `gt` (Graphite), `git-town`, `spr` |
| JavaScript and TypeScript | pnpm |

## Layout

```text
CLAUDE.md      the rules, as used
agents/        the four pass agents
install.sh     copies both into ~/.claude (and the Windows profile on WSL)
install.ps1    the same for Claude Code on Windows
```

## Contributing

Issues and pull requests are welcome. Read [CONTRIBUTING.md](./CONTRIBUTING.md) and the
[Code of Conduct](./CODE_OF_CONDUCT.md) first. Changes are listed in the [changelog](./CHANGELOG.md).

## License

[MIT](./LICENSE)
