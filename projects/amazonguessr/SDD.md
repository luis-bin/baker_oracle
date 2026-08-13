# AmazonGuessr — Main SDD (Project Constitution)

> The constitution is the top of the spec hierarchy. Every spec, plan, and task
> must comply with these principles. When a decision conflicts with a principle,
> the principle wins — or the constitution must be explicitly amended first.
>
> This document is machine-read by the Baker Oracle MCP server. Amendments land
> via the `Amend SDD` GitHub Action as pull requests — never as silent edits.

## 1. Purpose

AmazonGuessr is a "The Price Is Right"–style party game. Players are shown real
(or realistic) Amazon products and compete to guess their price. It is meant to
be fun, fast, and shareable — and to earn via Amazon affiliate links on the
products shown.

## 2. Principles

1. **Spec before code.** Behaviour is defined in `specs/` first. Code is
   downstream of the spec. Change the spec, then the code — never the reverse
   silently.
2. **Ship v0 playable, not perfect.** The first milestone is a game a group can
   actually play end-to-end. Cut scope, not playability.
3. **No hard dependency on the Amazon API.** We do not have API access. The
   product catalog is behind a `ProductSource` interface so any feed (v0: the
   Fake Store API, with a local-catalog fallback) can slot in later without
   touching game logic.
4. **Game logic is pure and testable.** Scoring, rounds, and winner
   determination are pure functions with unit tests — independent of UI and data
   source.
5. **Affiliate-ready.** Every product carries an affiliate link. Revenue is a
   first-class feature, not a bolt-on.
6. **Small, reviewable units.** Work lands as small tasks that map to the spec,
   each independently verifiable.

## 3. Locked v0 decisions

These were decided at project start. Changing one is a constitution amendment.

| Decision       | v0 choice                          | Rationale |
|----------------|------------------------------------|-----------|
| Multiplayer    | **Local hotseat** (pass-the-device)| No backend/accounts/network; playable solo for testing |
| Scoring        | **Points by closeness**            | Everyone scores every round; better competitive arc |
| Platform       | **Web (Next.js)**                  | Shareable by link; affiliate links open natively |
| Timer          | **One shared 1-min clock per round** | All players race the same minute |
| Currency       | **Euro (€)**                        | France-based; formatted with `fr-FR` locale |
| Data source    | **Fake Store API** (local JSON fallback) | No Amazon API access; free hosted catalog behind a `ProductSource` interface |
| Affiliate      | **Placeholder tag** until Associates account | Tagged in one place (`lib/format.ts`) |

## 4. Out of scope for v0

- Online/real-time multiplayer, lobbies, accounts
- Real Amazon Product Advertising API integration
- Persistence of scores/leaderboards across sessions
- Payments, ads beyond affiliate links

## 5. Definition of done (v0)

A group can sit around one screen, set up N players and X rounds, play through
every round guessing prices, see per-round and final scores, and at the end
click through to each product via an affiliate link.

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

### 2026-08-13 — Networked real-time multiplayer (time attack)

**Proposed by:** Luis Bin

**Amendment:**

**Amends:** Section 3 (Locked decision: Multiplayer — "Local hotseat") and Section 4 (Out of scope: "Online/real-time multiplayer, lobbies, accounts").

**Change:** Add a networked "time attack" mode where players join a shared room from their own devices and race the same clock in real time, with live shared state. Local hotseat remains the default/fallback mode.

**Scope guard (to keep this from eating v0):** No accounts and no persistence — ephemeral rooms via a shareable code, in-memory server state only. This deliberately stays inside the *rest* of Section 4 (no accounts, no cross-session leaderboards).

**Justification (recorded verbatim):**

> Time attack on separate devices is the game's most shareable and most fun form; hotseat undersells it. The `ProductSource` seam and the pure engine (Principle 4) already isolate game logic from I/O, so a network transport can slot behind the existing boundaries without rewriting scoring. The change is bounded by a scope guard — ephemeral rooms via a shareable code, in-memory server state only, no accounts and no persistence — so it stays inside the rest of Section 4 and does not open the door to lobbies/accounts/leaderboards. Local hotseat remains the default mode so v0 stays playable per Principle 2.
