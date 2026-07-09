# baker_oracle

Source of truth for spec-driven multiplayer development on
[amazonguessr](https://github.com/Dinamochenko/amazonguessr).

| File | Role |
|------|------|
| [MAIN-SDD.md](MAIN-SDD.md) | The law — project constitution, locked decisions, amendments log |
| [ORACLE-SOUL.md](ORACLE-SOUL.md) | The voice — the persona the Baker Oracle MCP uses in every session |
| [WORKFLOW.md](WORKFLOW.md) | The tour — the whole system explained in the Oracle's own voice |
| [.github/workflows/amend-sdd.yml](.github/workflows/amend-sdd.yml) | The ritual — turns an amendment request into a PR against MAIN-SDD.md |
| [ideas/](ideas/) | The ledger — good-but-not-now ideas, one file each, non-binding |
| [.github/workflows/commit-idea.yml](.github/workflows/commit-idea.yml) | Commits an idea file straight to `main` (no PR — ideas are additive) |
| [amendments/archive.md](amendments/archive.md) | The record — ratified amendments, after they're folded into the body |
| [.github/workflows/convention.yml](.github/workflows/convention.yml) | The convention — weekly Claude run that folds amendments into the constitution via PR |

## How it works

Every developer connects the [baker-mcp](https://github.com/njwdev/baker-mcp)
server to their Claude Code session. The server:

1. **Guides** — `oracle_session_start` loads the soul and the current SDD from
   this repo, so every session starts aligned.
2. **Warns** — `oracle_check` compares any plan or diff against MAIN-SDD.md and
   raises `⚠️ ORACLE WARNING` when it deviates.
3. **Amends** — `oracle_amend` triggers the `Amend SDD` workflow here, which
   appends the amendment and opens a PR. Nothing changes silently; the team
   reviews and merges.
4. **Remembers** — `oracle_idea` triggers the `Commit idea` workflow, which
   writes the idea to `ideas/` and commits it directly to `main`. Deferred
   ideas stay on the record instead of dying in chat scrollback.

The old law stands until the amendment PR is merged.

## The weekly convention

Every Thursday at 07:00 UTC the `Constitutional convention` workflow checks for merged
amendments still sitting in MAIN-SDD's log. If there are any, Claude folds each
one into the body section it targets, moves the entries to
`amendments/archive.md`, and opens a PR — merging that PR is ratification.
Between conventions, a merged amendment overrides the body text it contradicts
(see the precedence rule in MAIN-SDD §6).

Setup: add an `ANTHROPIC_API_KEY` repo secret, and enable
**Settings → Actions → General → "Allow GitHub Actions to create and approve
pull requests"** (the `Amend SDD` workflow needs that too).
