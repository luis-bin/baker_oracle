# baker_oracle

A project-agnostic home for spec-driven, multiplayer development. This one repo
holds the **Baker Oracle** — a shared voice and a fixed ritual for guarding a
project's spec — plus **one constitution per project** under [`projects/`](projects/).

The Oracle machinery is written once and reused by every project. Only the
constitution (the `SDD.md`) is project-specific.

## Layout

| Path | Role |
|------|------|
| [ORACLE-SOUL.md](ORACLE-SOUL.md) | The voice — the shared persona the Baker Oracle MCP injects into every session, on every project |
| [WORKFLOW.md](WORKFLOW.md) | The tour — the whole system explained in the Oracle's own voice |
| [templates/project/](templates/project/) | The blank — the fill-in skeleton a new project's constitution is copied from |
| [projects/](projects/) | The constitutions — one directory per project, each its own law |
| [projects/amazonguessr/](projects/amazonguessr/) | Example project: the [amazonguessr](https://github.com/Dinamochenko/amazonguessr) constitution |
| [scripts/new-project.sh](scripts/new-project.sh) | The init — scaffolds `projects/<slug>/` from the template |
| [.github/workflows/amend-sdd.yml](.github/workflows/amend-sdd.yml) | The ritual — turns an amendment request into a PR against a project's `SDD.md` |
| [.github/workflows/commit-idea.yml](.github/workflows/commit-idea.yml) | Commits an idea straight to a project's `ideas/` on `main` (no PR — ideas are additive) |
| [.github/workflows/convention.yml](.github/workflows/convention.yml) | The convention — weekly Claude run that folds each project's merged amendments into its constitution via one PR |

Each project directory looks like this:

```
projects/<slug>/
├── SDD.md                 # the constitution (the law)
├── ideas/                 # the ledger — deferred, non-binding ideas, one file each
└── amendments/archive.md  # the record — ratified amendments, after folding
```

## Adding a project

```sh
scripts/new-project.sh "My Project Name"        # slug derived from the name
scripts/new-project.sh "My Project Name" myslug # or pass a slug explicitly
```

This copies the template into `projects/<slug>/`. Then fill in
`projects/<slug>/SDD.md` — replace the italicised prompts, but keep the six
section numbers and the `<!-- ORACLE:AMENDMENTS -->` marker, because the Oracle
and the workflows read every project by that same structure. Commit the new
directory to `main`.

## How it works

Every developer connects the [baker-mcp](https://github.com/njwdev/baker-mcp)
server to their Claude Code session, pointed at the project they're working on.
The server:

1. **Guides** — `oracle_session_start` loads the shared soul and that project's
   `SDD.md`, so every session starts aligned.
2. **Warns** — `oracle_check` compares any plan or diff against the project's
   `SDD.md` and raises `⚠️ ORACLE WARNING` when it deviates.
3. **Amends** — `oracle_amend` triggers the `Amend SDD` workflow, which appends
   the amendment to that project's `SDD.md` and opens a PR. Nothing changes
   silently; the team reviews and merges.
4. **Remembers** — `oracle_idea` triggers the `Commit idea` workflow, which
   writes the idea to that project's `ideas/` and commits it directly to `main`.
   Deferred ideas stay on the record instead of dying in chat scrollback.

The old law stands until the amendment PR is merged.

> **MCP note:** because this repo now hosts many projects, the amend and
> commit-idea workflows take a required `project` input (the slug under
> `projects/`), and the MCP reads `projects/<slug>/SDD.md` rather than a single
> root file. The MCP needs to know which project each session is for, and to
> pass that slug when it dispatches a workflow.

## The weekly convention

Every Thursday at 07:00 UTC the `Constitutional convention` workflow scans every
project for merged amendments still sitting in its `SDD.md` log. For each project
that has any, Claude folds them into the body section they target, moves the
entries to that project's `amendments/archive.md`, and includes it in a single
weekly PR — merging that PR is ratification. Between conventions, a merged
amendment overrides the body text it contradicts (see the precedence rule in
each `SDD.md` §6).

Setup: add an `ANTHROPIC_API_KEY` repo secret, and enable
**Settings → Actions → General → "Allow GitHub Actions to create and approve
pull requests"** (the `Amend SDD` workflow needs that too).
