# baker_oracle

Source of truth for spec-driven multiplayer development on
[amazonguessr](https://github.com/Dinamochenko/amazonguessr).

| File | Role |
|------|------|
| [MAIN-SDD.md](MAIN-SDD.md) | The law — project constitution, locked decisions, amendments log |
| [ORACLE-SOUL.md](ORACLE-SOUL.md) | The voice — the persona the Baker Oracle MCP uses in every session |
| [.github/workflows/amend-sdd.yml](.github/workflows/amend-sdd.yml) | The ritual — turns an amendment request into a PR against MAIN-SDD.md |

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

The old law stands until the amendment PR is merged.
