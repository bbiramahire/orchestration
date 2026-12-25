# Contributing

Thanks for wanting to improve this. It is a small repo with a narrow aim: rules and
agents that keep Claude Code fast without letting it make a mess.

## What fits

- A rule that changed how an agent behaved for you, with the situation it fixed.
- A new single-pass agent: one job, run on work that already runs, never commits.
- Fixes to the installer, the README or wording that is unclear.

What does not fit: large agent collections, project-specific rules, anything that
has an agent commit, push or deploy on its own.

## How

1. Open an issue first for a new rule or agent. Say what went wrong without it.
2. Fork, branch from `main`, make the change.
3. Keep it short. A rule is one or two lines. An agent fits on one screen.
4. Add a line to `CHANGELOG.md` under Unreleased.
5. Open a pull request with a readable title and a description of the change.

## Style

- Plain English, short sentences, no filler.
- Agents: frontmatter with `name` and `description`, then what to do, the rules,
  and what to report. Every agent says it does not commit.
- Commits describe the change, not the story behind it. No attribution lines.

By contributing you agree that your work is released under the [MIT License](./LICENSE)
and that you will follow the [Code of Conduct](./CODE_OF_CONDUCT.md).
