# <Your project name> — Main SDD (Project Constitution)

> The constitution is the top of the spec hierarchy. Every spec, plan, and task
> must comply with these principles. When a decision conflicts with a principle,
> the principle wins — or the constitution must be explicitly amended first.
>
> This document is machine-read by the Baker Oracle MCP server. Amendments land
> via the `Amend SDD` GitHub Action as pull requests — never as silent edits.
>
> ---
> **How to fill this in:** replace each _italicised prompt_ below with your
> project's real content. Keep the six section headings and their numbers
> exactly as they are — the Oracle's rules cite them by number (e.g. "Section 4")
> and by structure, and every project in this repo is read the same way. Delete
> this instruction block when you're done, but **leave the
> `<!-- ORACLE:AMENDMENTS -->` marker at the very bottom** — the amendment and
> convention workflows depend on it.

## 1. Purpose

_One paragraph: what this is, who it's for, and how it earns its keep. Be
concrete — a stranger should finish this paragraph knowing what "the thing" is
and why it exists._

## 2. Principles

_The durable commitments that every spec, plan, and task must comply with.
Number them. Write each as an imperative with a one-line rationale. These are
the lines the Oracle quotes when it warns, so make them quotable._

_Two the Baker system recommends keeping (rewrite freely, but they pull their
weight in almost any project):_

1. **Spec before code.** Behaviour is defined in `specs/` first. Code is
   downstream of the spec. Change the spec, then the code — never the reverse
   silently.
2. **Small, reviewable units.** Work lands as small tasks that map to the spec,
   each independently verifiable.

_Add the principles specific to your project below._

## 3. Locked v0 decisions

_The decisions that, once made, cost a constitutional amendment to change. This
is the table the Oracle checks a plan or diff against most often, so be
specific: name the choice, not just the topic. Delete the example row._

| Decision       | v0 choice                          | Rationale |
|----------------|------------------------------------|-----------|
| _<the topic>_  | _<the specific choice you locked>_ | _<why this over the alternatives>_ |

## 4. Out of scope for v0

_A list of good ideas scheduled for a later version of you — the version that
has already shipped something. Not a list of bad ideas. Be explicit; the Oracle
points here when it turns work away, and vagueness here becomes an argument
later._

- _<thing you are deliberately not doing yet>_

## 5. Definition of done (v0)

_One paragraph describing the smallest end-to-end thing that counts as shipped.
Concrete and testable: someone should be able to read this and say "yes, we did
that" or "no, not yet" with no debate._

## 6. Amendments

Amendments are appended below by the `Amend SDD` workflow and take effect only
once their pull request is merged. Each entry records what changed, who pushed
for it, and why the Oracle's warning was overruled.

**Precedence rule:** between conventions, a merged amendment entry below
overrides any body text it contradicts. Once a week, the `Constitutional
convention` workflow folds pending amendments into the body sections above and
moves the entries to [amendments/archive.md](amendments/archive.md) — via a PR
whose merge is the act of ratification. After ratification, the body is
authoritative again.

<!-- ORACLE:AMENDMENTS -->
