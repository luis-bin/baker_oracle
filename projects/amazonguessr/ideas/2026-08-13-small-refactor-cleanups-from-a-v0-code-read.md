# Small refactor cleanups from a v0 code read

- **By:** Luis Bin
- **Date:** 2026-08-13
- **Context:** Came up during a general tidy-up read of the v0 codebase. The code is already well-layered and tested; these are the only cleanups worth standing behind, none urgent.

A read of the v0 codebase (store, engine, format, API route, components) found it in good shape. Three low-risk cleanups, ranked by value-to-risk:

**1. Extract guess parsing into a testable helper (highest value).**
`RoundView` parses user input inline — `Number(value.replace(",", "."))`, then `Number.isFinite`, then `n < 0` — while `store/game-store.ts submitGuess` separately clamps with `Math.max(0, value)`. That input logic (locale comma handling, finiteness, non-negativity) lives in JSX where no unit test reaches it. Pull it into `parseGuess(input: string): number | null` in `lib/` with unit tests. Bonus: the pending networked time-attack mode would reuse it.

**2. Memoize the product source (marginal).**
`lib/catalog/index.ts getProductSource()` news up a fresh `FakeStoreProductSource` on every `/api/products` call. A module-level singleton reads more clearly as "one active source." ~2 lines.

**3. Narrow `revealPatch`'s parameter type (cosmetic).**
In `store/game-store.ts`, `revealPatch` takes the whole `GameState` but touches only five fields. Narrow to a `Pick<...>` to document its real dependencies. No behaviour change.

Only #1 is worth a dedicated commit; #2 and #3 are "if you're already in the file" changes.
