This page is the **strength** half of the quality evidence for `001-subscription-port`. The [traceability proof](24-traceability-test-list-and-coverage-proof) establishes that every requirement in the spec is exercised by a named test that was seen failing first; mutation testing establishes the harder claim — that those tests would **fail** if the implementation were broken in a specific way. The scope of this page is exactly three things: the root `mutation-test.xml` scope contract, the semantics of the `mutation_test` 1.8.1 run it configures, and the `/speckit.tdd.verify` audit gate that converts a mutation run into a verdict and remediation tasks. The red-green mechanics that produce the tests being graded live in [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes); the requirement-id anatomy lives in [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids).

Sources: [mutation-test.xml](mutation-test.xml#L1-L22), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L131-L169)

## The Question Mutation Testing Answers

Line coverage answers *"did this line run?"* — a question a suite with zero assertions can score 100% on. Mutation testing answers *"would a change to this line have been caught?"*, which is the only mechanical proxy for "are these tests real". The rubric states the distinction without hedging: coverage says a line ran, mutation says a change to that line would have been caught, and it is the only mechanical answer to the tautologies and vacuous assertions that read fine in review. The tool frames the same argument from the QA side: high line and branch coverage is reachable while testing only a fraction of observable behavior, with the worst case being tests that call every method to reach coverage and contain no assertions at all.

Sources: [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L131-L135), [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L22-L23)

A mutation run classifies every generated mutant into one of four outcomes, and the distinction between the last three is where audits usually go wrong. `Detected` means the suite failed, which is the only outcome that counts as a kill. `Undetected` means the suite stayed green — a specific bug the suite would ship. `Timeout` means the mutant made the test command hang, and `NotCovered` means the mutated line was never instrumented as covered. In the scoring arithmetic, both `Timeout` and `NotCovered` fall outside the "found" counter, so they lower the score exactly like survivors do.

Sources: [mutation-test.xml](mutation-test.xml#L19-L21), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L137-L150)

```mermaid
flowchart LR
    S[spec.md<br/>9 AC + 11 FR] -->|zfa tdd plan| P[test-list.md<br/>12 behaviors]
    P -->|zfa tdd gen| T[31 tests<br/>12 TDD + 19 shipped]
    T -->|dart test --coverage| C[lcov<br/>optional]
    C --> M[mutation_test 1.8.1<br/>5 production files]
    T -->|test command| M
    M --> R[mutation-test-report/<br/>gitignored]
    R --> V{zfa tdd verify}
    P --> V
    V -->|exit 0| OK[PASS / PASS_WITH_GAPS]
    V -->|exit 1| FIX[survivor → HIGH<br/>remediation tasks]
    V -->|exit 3| PLAN[spec drift → re-plan]
```

The chain is intentionally split across two directories: the tests and their evidence live in `packages/zuraffa_subscriptions` and `specs/001-subscription-port/tdd`, while the mutation scope lives at the repo root because it describes the whole evidence workflow rather than the published package. `PUBLISH.md` records that boundary explicitly — the behavioral contract and the mutation audit stay at the root and the publish pipeline never touches them.

Sources: [PUBLISH.md](PUBLISH.md#L30-L34), [04-engine-receipt.json](specs/001-subscription-port/tdd/04-engine-receipt.json#L1-L29)

## The Scope Contract: Five Files, 429 Lines

`mutation-test.xml` is not a default configuration — it is a deliberate narrowing of the tool's default behavior. Run with no arguments, `mutation_test` assumes `dart test` and mutates every `.dart` file under `lib/`, which for this package would include the generated CRUD stack, the Zorphy entities and the `.g.dart`/`.zorphy.dart` parts. The config replaces that with an explicit five-file allowlist, and the comment above the element list states the rationale: the production files are the honest mutation target, while the test harness of the feature is excluded because its `expect`s *are* the assertions, so mutating it is noise.

Sources: [mutation-test.xml](mutation-test.xml#L2-L18)

| Scoped file | Lines | What it owns | Behaviors that must kill its mutants |
| --- | --- | --- | --- |
| `lib/src/subscription_service.dart` | 216 | purchase → entitlement mapping, clock derivation, gating, snapshot, DI | U1–U8, A1 |
| `lib/src/data/store/in_memory_subscription_store.dart` | 83 | catalog gating, exactly-once scripting, restore view, idempotent finish | U11, U3 |
| `lib/src/domain/entities/enums/purchase_state.dart` | 9 | the seven-value purchase outcome enum incl. `revoked` | U6 |
| `lib/src/domain/entities/enums/entitlement_state.dart` | 11 | the six-value entitlement state enum | U5, U6 |
| `lib/src/domain/store/subscription_store.dart` | 110 | the port contract, `PurchaseRequest`/`StorePurchase`, typed errors | U2, U7 |

Sources: [mutation-test.xml](mutation-test.xml#L12-L18), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L1-L216), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L1-L83), [purchase_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/purchase_state.dart#L1-L9), [entitlement_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/entitlement_state.dart#L5-L12), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L110)

Two properties of the scope are worth internalising before reading any score. First, **the paths are resolved from the process working directory, not from the config file's location**: `<file>` entries are read as given, while `working-directory` applies only to the spawned test command. The documented invocation is therefore a repo-root command, and the single `<command>` runs `dart test -j 4` inside `packages/zuraffa_subscriptions`. Second, **the scope is a closed set of 429 production lines**, which is what makes the audit tractable at all: a whole-repo mutation run is a CI job measured in hours, and the rubric is explicit that a whole-repo run is not an audit step.

Sources: [mutation-test.xml](mutation-test.xml#L9-L21), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L137-L140)

One historical detail: the scope comment justifies the exclusion by pointing at `lib/tdd` subjects, but the generated subjects now live under `test/tdd/001-subscription-port/subjects/`. The rationale still holds — the subjects carry the assertions — while the path in the comment is a fossil of the pre-move layout, the same relocation recorded in the provenance ledger and discussed on the [traceability page](24-traceability-test-list-and-coverage-proof).

Sources: [mutation-test.xml](mutation-test.xml#L4-L7), [u5_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u5_subject.dart#L1-L35)

## Anatomy of the Command Block

The `<commands>` block is a single element with four optional attributes, and only two of them are load-bearing in this repository. `group` labels the command for the per-group statistics table in the report; `working-directory` sets the cwd of the spawned process; `timeout` (seconds) is absent here, which means a hanging mutant is never converted into a `Timeout` classification; and `expected-return` documents the exit code that must be observed for the suite to count as green.

Sources: [mutation-test.xml](mutation-test.xml#L19-L21)

| Attribute | Present in this config | Effect |
| --- | --- | --- |
| `group="test"` | yes | statistics row `Detected by: test` in the report |
| `working-directory` | `packages/zuraffa_subscriptions` | cwd for `dart test`; the package is where `pubspec.yaml` lives |
| `expected-return="0"` | yes (inert) | 1.8.1 parses the attribute name `expected`; the field already defaults to `0`, so behavior is correct by default rather than by declaration |
| `timeout` | no | a mutant that loops forever would hang the run instead of being scored `Timeout` |

Sources: [mutation-test.xml](mutation-test.xml#L20-L20), [dart_test.yaml](packages/zuraffa_subscriptions/dart_test.yaml#L1-L10)

The inert `expected-return` is a genuine documentation-versus-parser drift rather than a defect: the tool's own example configs spell the attribute `expected-return`, the 1.8.1 parser reads `expected`, and the default value is `0` — which is exactly what this config asks for. The practical consequence is that the config would silently keep working if someone changed the value to a non-zero expectation, because the change would never be read.

Sources: [mutation-test.xml](mutation-test.xml#L20-L20), [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L22-L22)

The documented run command is `dart run mutation_test mutation-test.xml -f md -o mutation-test-report`, and two of its three flags deserve comment. `-o mutation-test-report` writes into a directory that `.gitignore` excludes under the heading "mutation audit reports", so the audit is **reproducible but not archived** — the numbers live in the report and in whatever prose quotes them. `-f md` selects the markdown reporter, which 1.8.1 prints a deprecation notice for and recommends replacing with the HTML reporter; the markdown output is a single `mutation-test-report.md` with a summary table plus one section per file listing undetected mutations.

Sources: [mutation-test.xml](mutation-test.xml#L9-L9), [.gitignore](.gitignore#L11-L12)

A third flag conflict is worth flagging because it is a fleet rule, not a preference. The command pins `-j 4` and `dart_test.yaml` sets `concurrency: 4`, while the fleet guard in `AGENTS.md` caps test concurrency at **2** on a shared host (the rule cites a load-260 starvation incident) and states that a repo whose `dart_test.yaml` carries `concurrency: 2` already defaults to it. A mutation run executes the full 31-test suite once per mutant, so this is the one place in the repository where the concurrency cap is exceeded by configuration rather than by an ad-hoc flag.

Sources: [mutation-test.xml](mutation-test.xml#L20-L20), [dart_test.yaml](packages/zuraffa_subscriptions/dart_test.yaml#L5-L6), [AGENTS.md](AGENTS.md#L153-L173)

## What the Tool Actually Mutates — and What It Cannot

The builtin Dart rule set is a fixed catalogue of textual rewrites, and knowing the catalogue is what lets you predict which production lines carry real mutants. Comparison literals swap (`==`↔`!=`, `<=`→`==`/`<`, `>=`→`==`/`>`), conditions are negated (`if (x)` → `if (!(x))`), `&&`/`||` chains are negated or swapped, numbers are negated, arithmetic operators flip (`+`→`-`, `*`→`/`), 2–4 argument call sites are permuted, list literals with elements are emptied, and non-returned void calls are deleted. Comments, imports/exports, `++`/`--` and loop headers are excluded by default — the loop exclusion exists specifically to stop mutants from making the suite run forever.

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L22-L22), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L152-L166)

| Rule class | Production line it targets | Behavior that must kill it |
| --- | --- | --- |
| `==` → `!=` | `entitlement.userId == userId` filter | U2, U5 (per-user isolation) |
| `\|\|` → `&&` | active-or-grace gate in `hasEntitlement` | U6, A1, shipped gate tests |
| `if` negation | catalog gate `if (catalog[id] == null)` | U7, U11 (`product_unavailable`) |
| `if` negation | `if (!finished.contains(id))` | U3, U11 (finish logged once) |
| `if` negation | revoked-verbatim guard | U6 (revoked survives the clock) |
| `if` negation | `if (expiresAt == null)` | U5 (null expiry never derived) |
| number negation | `Duration(days: 3)` default grace | U5 (default-window assertions) |
| arithmetic flip | `expiresAt + gracePeriod.inMilliseconds` | U5 (grace-window edges) |
| void-call removal | `ownedPurchases.add(purchase)` | U11 (restore accumulates) |

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L98-L126), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L173-L190), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L59-L82)

The blind spot is precise and consequential: **bare `<` and `>` are not in the literal comparison set**. The two comparisons that define the entire clock contract — `stamp < expiresAt` and `stamp < expiresAt + gracePeriod.inMilliseconds` — are therefore never mutated as comparisons. What the tool *does* mutate on that second line is the `+`, which is a real and killable mutant, but the inclusive-at-`expiresAt` / exclusive-at-`expiresAt + grace` semantics are pinned only by hand-written expectations at `9999`, `10000`, `10000 + 3·day − 1` and `10000 + 3·day`, plus a zero-window case. This is exactly the situation the rubric's deliberate-mutant protocol exists for: invert a comparison by hand, run the behavior's test, require red, restore, re-run green, and record the mutant.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L180-L189), [u5_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u5_subject.dart#L58-L92), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L152-L167)

A second, quieter blind spot: string literals are excluded from mutation in the Dart configuration, so the stable machine codes in the typed-error factories (`cancelled`, `product_unavailable`, `store_unavailable`, `pending`) generate no mutants. The taxonomy is pinned by U7's `code` assertions and by the shipped suite's typed-error tests, not by the mutation score — which is the correct division of labour, but it means a 100% score is not evidence that the error taxonomy is covered.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L67-L91), [u7_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u7_subject.dart#L30-L70)

## Reading the Rating: What "rating-A" Actually Claims

The package changelog closes the 1.0.0 entry with "a rating-A mutation audit over the production surface", and the rating is not a metaphor — it is a threshold table the tool applies to the detected fraction. The default failure threshold is 80%, and the letter grades are `A` at 100%, `B` at ≥80%, `C` at ≥60%, `D` at ≥40%, `E` at ≥20%, `F` below that. Because the score is computed as `100 − undetected/total` and `undetected = total − found`, **rating A means every generated mutant was detected**: no survivors, no timeouts, no uncovered mutants.

Sources: [CHANGELOG.md](CHANGELOG.md#L108-L111), [packages/zuraffa_subscriptions/CHANGELOG.md](packages/zuraffa_subscriptions/CHANGELOG.md#L74-L77)

| Rating | Detected fraction | Audit reading |
| --- | --- | --- |
| `A` | 100% | every mutant killed; no survivor of any class |
| `B` | ≥80% | kills the suite's threshold; survivors must be triaged individually |
| `C`–`F` | <80% | below the tool's own success line; treat as unproven |
| `N/A` | no limits configured | not applicable — never produced by the default profile |

Sources: [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L189-L201)

Two scope facts make the claim narrower than it sounds, and both are structural rather than accidental. No lcov file is passed to the run, and the tool treats a file with no coverage info as fully covered — so `Not covered by tests` is structurally zero and the score is a pure kill ratio over the five scoped files. And the score is only comparable to a future score if it is reported with its scope and tool version, which is the rubric's explicit rule: an unscoped score is not comparable to anything.

Sources: [mutation-test.xml](mutation-test.xml#L9-L20), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L141-L150)

## The Audit Gate: `/speckit.tdd.verify`

The audit is not a human reading a report; it is a hook. The `tdd` extension registers `speckit.tdd.verify` as an `after_implement` hook — enabled, optional, priority 10 — and the repo's `.specify/extensions.yml` carries the same registration with the description naming mutation results as one of its four outputs. In a zuraffa-wired repo the command is deterministic: after resolving the feature it dispatches to `zfa tdd verify --feature <slug>` and interprets the exit code rather than re-deriving the audit itself.

Sources: [extensions.yml](.specify/extensions.yml#L58-L67), [extension.yml](.specify/extensions/tdd/extension.yml#L52-L56), [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L28-L40)

```mermaid
flowchart TD
    A[speckit.tdd.verify] --> B{zfa present<br/>and .zfa.json?}
    B -->|no| F[LLM-guided fallback<br/>same rubric]
    B -->|yes| C[zfa tdd verify --feature slug]
    C --> D{exit code}
    D -->|0 passed| E[report killed / survived / timed_out<br/>restoration verified]
    D -->|1| G[survivor table<br/>--> fix: weak test]
    D -->|non-zero preflight_red| H[suite red at baseline<br/>back to tdd.run]
    D -->|2 or 3| I[grammar / contract drift<br/>re-plan, exit 3 = spec hash]
    G --> J[append remediation tasks<br/>cap 3 passes]
    J --> C
```

Sources: [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L1-L74)

| Exit | Meaning | Required response |
| --- | --- | --- |
| `0` | gate `passed` — mutants killed, restoration verified | report counts and the verification path |
| `1` | at least one survivor — a test is weak | per-mutant table with the `--> fix:` pointer; one remediation task per survivor unless `--no-tasks` |
| non-zero (`preflight_red`) | suite red at baseline; verify refuses to audit red | report failing tests, return to `/speckit.tdd.run` |
| `2` / `3` | grammar or contract drift; `3` is spec-hash drift | report verbatim, re-plan |

Sources: [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L41-L70), [traceability.md](specs/001-subscription-port/tdd/traceability.md#L3-L11)

The remediation loop is bounded on purpose: append one task per finding to `tasks.md`, drive them through `/speckit.tdd.run` so they are picked up as new behaviors, re-run the audit, and stop after three passes with the verdict reported each time. The rubric adds the non-negotiable constraint that the auditor never fixes what it grades — findings become tasks, and fixing inside the audit destroys the only thing that made the grade worth reading.

Sources: [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L62-L70), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L279-L293)

## Where a Survivor Lands: Verdict Semantics

Mutation is not one input among many in the verdict — it is a **veto**. A single surviving mutant inside a behavior marked `DONE` is a `HIGH` finding and forces `FAIL`, because that test does not test what it claims. Conversely, mutation that was never measured is not a failure but a gap, and the feature lands in `PASS_WITH_GAPS` with the gap listed individually. The audit fails closed: missing evidence is never a pass by default.

Sources: [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L189-L201)

| Verdict | Mutation clause | Other conditions |
| --- | --- | --- |
| `PASS` | survivors triaged, none inside a `DONE` behavior | every behavior `PROVEN`/`LIKELY`; no `HIGH` smells; every AC has an end-to-end test |
| `PASS_WITH_GAPS` | mutation unmeasured is an explicit gap | no `HIGH` smells, no untested criteria; weak evidence listed individually |
| `FAIL` | any surviving mutant inside a `DONE` behavior | any `HIGH` smell, `TEST_AFTER`/`NO_TEST` behavior, weakened test, or untested criterion |
| `BLOCKED` | audit could not run | no runner, red baseline unrelated to the feature, or no test list |

Sources: [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L196-L199)

The report that carries the verdict is `specs/<feature>/tdd/verification.md`, overwritten each run with prior runs kept in git history. Its front matter is where mutation becomes machine-readable — `mutation_score` annotated with its scope and tool version, `mutants_survived` annotated with the triage judgment — and its `## Mutation results` table lists every mutant with the behavior that should have caught it, whether it survived, and a judgment that separates real survivors from equivalent mutants. The rubric's instruction is to judge, not to dump the raw list: a survivor is a specific bug the suite would ship, while an equivalent mutant is a change with no observable effect.

Sources: [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L204-L268)

## Auditing the Audit: Evidence Status in This Repository

An advanced reader should not accept "rating-A" as a live fact. Five observations are directly verifiable and each one changes how much weight the claim can bear.

| # | Observation | Consequence |
| --- | --- | --- |
| 1 | No `verification.md` exists in `specs/001-subscription-port/tdd/` — the directory holds the plan, ledgers, receipts and fixtures only | the rating-A claim survives only as changelog prose; the audit must be re-run to produce a current verdict |
| 2 | `mutation-test-report/` is gitignored | reports are reproducible artifacts, never archived evidence |
| 3 | Neither `cycle-log.md` nor `journal.json` contains any mutation entry | mutation sits outside the per-cycle evidence chain; it is a post-hoc gate, not a per-behavior record |
| 4 | The traceability block pins a `spec-hash` that no longer matches `spec.md` | verify exits `3` (drift) before mutation is reached — re-plan first, then audit |
| 5 | `-f md` is deprecated, `expected-return` is unparsed, `-j 4` exceeds the fleet cap of 2 | the run is correct but the config carries three fixable bits of drift |

Sources: [04-engine-receipt.json](specs/001-subscription-port/tdd/04-engine-receipt.json#L1-L29), [.gitignore](.gitignore#L11-L12), [traceability.md](specs/001-subscription-port/tdd/traceability.md#L3-L11), [mutation-test.xml](mutation-test.xml#L9-L20), [AGENTS.md](AGENTS.md#L153-L173)

Observation 3 is the most architecturally interesting. The TDD engine's evidence chain is per-behavior and hash-bound: `artifacts.json` joins a behavior id to a runnable test name, `run-state.json` holds the state map, `provenance-ledger.json` holds a `diffHash` per generated file, and the lane receipts close the loop with `done: 12`. Mutation testing cannot fit that shape, because a mutant is a property of an *implementation line* rather than of a behavior — the mapping is many-to-many, and the same line can be covered by several behaviors while a boundary between two lines is covered by none. That is why the audit records mutation as a feature-level verdict with a per-mutant table instead of as another ledger entry.

Sources: [artifacts.json](specs/001-subscription-port/tdd/artifacts.json#L1-L1), [run-state.json](specs/001-subscription-port/tdd/run-state.json#L1-L18), [04-engine-receipt.json](specs/001-subscription-port/tdd/04-engine-receipt.json#L1-L29), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L252-L268)

## Running the Audit Yourself

The full run is a repo-root command and it is slow by construction: one `dart test` execution per mutant over 429 production lines. The minimal loop is to copy the config, trim `<files>` to the single file under change, and run that — which is precisely the rubric's "scope the run to the files the feature changed" rule applied with the tool's own mechanism.

Sources: [mutation-test.xml](mutation-test.xml#L1-L22), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L137-L140)

| Purpose | Command |
| --- | --- |
| Install deps in the package under test | `cd packages/zuraffa_subscriptions && dart pub get` |
| Full scoped audit | `dart run mutation_test mutation-test.xml -f md -o mutation-test-report` |
| Read the result | `mutation-test-report/mutation-test-report.md` |
| Audit gate (deterministic) | `zfa tdd verify --feature 001-subscription-port` |
| Confirm the suite is green first | `dart test` (run inside the package) |
| Single behavior, for triage | `dart test test/tdd/001-subscription-port/u5_test.dart --plain-name "U5 — …"` |

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L12-L29), [mutation-test.xml](mutation-test.xml#L9-L9), [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L28-L35)

Triage order matters more than the score. A survivor on the revoked-verbatim guard is a refund-path bug and outranks a survivor on a log message; the rubric's tie-breaker is to map each survivor to the behavior that should have caught it and treat any survivor inside a `DONE` behavior as blocking. In this codebase the highest-risk lines are the mapping table, the revoked guard and the two clock boundaries — money, entitlement and revocation all live there.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L190), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L141-L150)

## Where to Go Next

The mutation audit grades the proof built on [Traceability, Test List and Coverage Proof](24-traceability-test-list-and-coverage-proof); the cycles that produced each red and green are dissected in [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes). For the hook wiring, the extension set and the Dart stack profile that supplies the mutation command, read [Spec Kit Extensions and the Dart TDD Profile](26-spec-kit-extensions-and-the-dart-tdd-profile). To run any of the commands above, start at [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite). The two implementation files that attract the most consequential mutants are documented in [Clock Derivation: Active, Grace Window, Expiry and the Revoked Invariant](13-clock-derivation-active-grace-window-expiry-and-the-revoked-invariant) and [The Scriptable In-Memory Store as Test Seam and Reference Adapter](17-the-scriptable-in-memory-store-as-test-seam-and-reference-adapter).