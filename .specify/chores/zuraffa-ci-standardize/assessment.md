# Chore Assessment: standardize zuraffa_ci (zci_engine.sh) CI contract

- **Slug**: zuraffa-ci-standardize
- **Created**: 2026-12-26T05:40:00Z
- **Source**: pasted text — https://github.com/arrrrny/zuraffa_subscriptions/issues/19 (chore(ci): standardize zuraffa_ci (zci_engine.sh))
- **Verdict**: in scope
- **Size**: small

## Report (verbatim or summarized)

Issue #19 asks to bring `zuraffa_subscriptions` onto the standardized
`zuraffa_ci` (`^1.5.7`) local + hosted CI contract in one PR. Audited state
(2026-12-25) claimed `scripts/local_ci.sh: present`, `scripts/zci_engine.sh:
missing`, pubspec `zuraffa_ci: ^1.5.7`, calls into
`arrrrny/zuraffa_ci/.github/workflows/reusable-*.yml`. The clone shows the
audited pubspec value was stale: the working `pubspec.yaml` pins
`zuraffa_ci: ^1.5.8` (satisfies the ^1.5.7 pin; left untouched as out of
scope). The real defect: `scripts/local_ci.sh` is the OLD adapter
(`MIN=1.0.0`, no `zci_engine.sh` sourcing, no `ZURAFFA_CI_VERSION` pin, no
guard), and `scripts/zci_engine.sh` does not exist at all — so the adapter
never enforces a zuraffa_ci version and the dry-run passed only by not
touching the guard.

## Summary

Add the canonical `scripts/zci_engine.sh` from `zuraffa_ci` (byte-identical
to the package's `scripts/zci_engine.sh`, mode `+x`) and rewrite
`scripts/local_ci.sh` to source it, default `ZURAFFA_CI_VERSION:=^1.5.7`, run
`zci_engine_guard || exit 2`, then hand off to `zuraffa_ci:local_ci`. This is
a chore (tooling/CI adapter change, no user-facing behavior), not a bug or
feature.

## Constitution Check

The repo's `AGENTS.md` is the fleet pointer (load `~/.agents/AGENTS.md`);
no repo-specific constitution file overrides this. The change honors the
fleet rules: bounded commands, `/tmp` clone keyed by task id, no merges by
hand, PR through the pool, `Closes #19` keyword. No principle is violated.

## Affected Paths

- `scripts/zci_engine.sh` — **created** (does not exist; the adapter's missing
  activation contract).
- `scripts/local_ci.sh` — **rewritten** to source the guard, default the pin
  to `^1.5.7`, and guard before invoking the engine.
- `pubspec.yaml` — **not touched**: already `^1.5.8`, which satisfies the
  `^1.5.7` pin; the audited `^1.5.7` value was stale and changing it would be
  out of scope / a needless constraint edit.

## Proposed Approach

**Preferred**:
1. `cp` the canonical `scripts/zci_engine.sh` from
   `zuraffa_ci-1.5.8/scripts/zci_engine.sh` (identical to `1.5.7`), `chmod +x`.
2. Rewrite `scripts/local_ci.sh`: add `PATH` for the pub-cache bins, default
   and export `ZURAFFA_CI_VERSION:=^1.5.7`, source `zci_engine.sh`,
   `zci_engine_guard || exit 2`, then `exec dart pub global run
   zuraffa_ci:local_ci "$@"`.
3. Verify: `bash scripts/local_ci.sh --dry-run` exits 0 and prints the
   standardized job plan; a bogus pin (`^99.0.0`) makes the guard exit 2
   (pin enforced). Capture red (pre-change) and green (post-change).

**Alternatives** (optional): leave `local_ci.sh` on the old `MIN` check and
only add `zci_engine.sh` — rejected, because the old script never sources or
guards the pin, so criterion 2 would still fail.

**Paths likely to change**:
- `scripts/zci_engine.sh` (new)
- `scripts/local_ci.sh` (rewrite)

**Verification to run**:
- `bash scripts/local_ci.sh --dry-run` → exit 0, prints the job plan
- `ZURAFFA_CI_VERSION='^99.0.0' bash scripts/local_ci.sh --dry-run` → exit 2
- `test -x scripts/zci_engine.sh` → true

## Risks & Considerations

- The pin `^1.5.7` vs pubspec `^1.5.8`: `^1.5.7` is satisfied by `1.5.8`, so
  no activation churn; the guard will not re-activate on the resolved version.
- `zuraffa_ci` must be globally activatable (pub cache has 1.5.7/1.5.8; the
  guard activates the pin if the activated engine does not satisfy it).
- The `zuraffa_core` zci_engine.sh in the pub cache is an older dev build
  (93 lines, missing the helper functions); the canonical current file is
  `zuraffa_ci-1.5.8/scripts/zci_engine.sh` (103 lines), which is what
  `zci init` / the ^1.5.7 engine ships. Using that keeps the guard and the
  pinned engine consistent.

## Open Questions

- [NEEDS CLARIFICATION: none — the issue is unambiguous; the only stale item
  is the audited pubspec `^1.5.7` (actual `^1.5.8`, satisfied by the pin).]
