This page is the audit surface of the `001-subscription-port` feature: the three artifacts that convert *"we wrote some tests"* into *"every requirement in the spec is provably exercised by a named test that was seen failing first."* It covers the **traceability matrix** (requirement → behavior → status), the **test list** (the plan of behaviors with stable ids), and the **coverage proof chain** (the JSON ledgers and receipts that bind a behavior id to a runnable test name and a recorded exit code). It also documents how to re-derive the proof yourself, and five concrete drifts you will hit when you try.

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L1-L11), [test-list.md](specs/001-subscription-port/tdd/test-list.md#L1-L8)

## The Proof Stack: Plan, Evidence, Machine State

Coverage in this repository is not a percentage — it is a **three-layer chain** where each layer is a different file with a different mutability contract. The **plan layer** is `test-list.md` plus `traceability.md`: derived deterministically from `spec.md` by `zfa tdd plan`, rewritten whenever the plan evolves. The **evidence layer** is `cycle-log.md`: append-only, one entry per cycle, carrying the red output, the command, the exit code and the subject hash. The **machine layer** is the JSON set — `artifacts.json`, `run-state.json`, `pass-registry.json`, `provenance-ledger.json`, `journal.json` and the two lane receipts — which is what tooling re-reads to recompute the verdict without trusting the prose.

Sources: [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L1-L10), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L1-L4)

```mermaid
flowchart LR
    S[spec.md<br/>9 AC + 11 FR] -->|zfa tdd plan| P[test-list.md<br/>12 behaviors]
    S -->|zfa tdd plan| T[traceability.md<br/>20 statements]
    P -->|zfa tdd gen| G[test/*_test.dart<br/>+ subjects/*_subject.dart]
    G -->|zfa tdd run| E[cycle-log.md<br/>red/green/refactor]
    G -->|zfa tdd run| A[artifacts.json<br/>run-state.json]
    E -->|zfa tdd run| J[journal.json<br/>+ 04-engine/skin-receipt]
    A -->|zfa tdd verify| V{coverage proof}
    J --> V
    T --> V
    V -->|exit 0| OK[proven]
    V -->|exit 3| DRIFT[spec drift → re-plan]
```

The chain is deliberately redundant: the same fact (behavior `U1` is green) is recorded as prose in `cycle-log.md`, as a state string in `run-state.json`, and as a receipt count in `04-engine-receipt.json`. That redundancy is the audit's defence against a single edited file — the verify gate cross-checks the hash chain and the receipt set rather than accepting any one narrative.

Sources: [run-state.json](specs/001-subscription-port/tdd/run-state.json#L1-L18), [04-engine-receipt.json](specs/001-subscription-port/tdd/04-engine-receipt.json#L1-L29)

| Layer | File | Mutability | Primary consumer |
| --- | --- | --- | --- |
| Plan | `tdd/test-list.md` | rewritten as the plan evolves | humans, `/speckit.tdd.plan` |
| Plan | `tdd/traceability.md` | rewritten on re-plan; hash-pinned | `zfa tdd verify` |
| Evidence | `tdd/cycle-log.md` | **append only** | `/speckit.tdd.verify` audit |
| Machine | `tdd/artifacts.json` | appended per realized behavior | tooling, `zfa tdd status` |
| Machine | `tdd/run-state.json` | mutated per step | the run engine |
| Machine | `tdd/journal.json` | appended per cycle/phase | the aggregate verdict |
| Receipt | `tdd/04-engine-receipt.json`, `04-skin-receipt.json` | rewritten per lane run | the gate |

Sources: [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L12-L40), [journal.schema.json](specs/001-subscription-port/tdd/journal.schema.json#L1-L30)

## The Traceability Matrix: 20 Statements, 12 Automated, 8 Manual, 0 Gaps

`traceability.md` opens with a machine-readable block that is the coverage claim in five numbers: `statements: 20`, `automated: 12`, `manual: 8`, `open-gaps: 0`, plus the `spec-hash` the gate re-checks. The twenty statements are the nine acceptance scenarios (AC-1…AC-9) and the eleven functional requirements (FR-001…FR-011) — every normative statement in `spec.md` is enumerated exactly once, and the table below is the entire proof.

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L5-L13), [spec.md](specs/001-subscription-port/spec.md#L34-L39)

| Requirement | Spec line | Behavior | Status |
| --- | --- | --- | --- |
| AC-1 | 36 | **A1** | automated |
| AC-2 | 37 | — | manual (owner: U2) |
| AC-3 | 38 | — | manual (owner: U5, U8) |
| AC-4 | 56 | — | manual (owner: U7) |
| AC-5 | 57 | — | manual (owner: U4) |
| AC-6 | 58 | — | manual (owner: U6) |
| AC-7 | 74 | — | manual (owner: U11) |
| AC-8 | 75 | — | manual (owner: U11) |
| AC-9 | 76 | — | manual (owner: U3, U11) |
| FR-001 | 82 | **U1** | automated |
| FR-002 | 86 | **U2** | automated |
| FR-003 | 95 | **U3** | automated |
| FR-004 | 98 | **U4** | automated |
| FR-005 | 103 | **U5** | automated |
| FR-006 | 110 | **U6** | automated |
| FR-007 | 115 | **U7** | automated |
| FR-008 | 122 | **U8** | automated |
| FR-009 | 127 | **U9** | automated |
| FR-010 | 131 | **U10** | automated |
| FR-011 | 136 | **U11** | automated |

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L13-L34)

The arithmetic is exact and worth internalising: **12 automated = 1 acceptance behavior (A1) + 11 unit behaviors (U1…U11)**, and **8 manual = AC-2…AC-9**. Note that FR-001 and FR-010 are annotated in the spec as *"Already pinned by the shipped suite — out of this feature's additive scope"*, yet the plan still allocates automated rows U1 and U10 to them; the traceability matrix therefore proves them twice — once through the generated TDD lane and once through the pre-existing `subscription_test.dart` suite.

Sources: [spec.md](specs/001-subscription-port/spec.md#L83-L86), [spec.md](specs/001-subscription-port/spec.md#L132-L136)

## Manual Is a Declaration, Not a Gap

The single most misread cell in the matrix is `manual`. It does **not** mean "untested" — it means *"this acceptance scenario has no end-to-end automation of its own, and here is the unit behavior that carries the proof instead."* Every manual row names its owner explicitly, and every owner is itself an automated row, so the trace is **two-hop but closed**: AC → manual declaration → unit behavior → generated test → recorded red/green cycle. `open-gaps: 0` is the assertion that no row lacks such a destination.

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L15-L23), [traceability.md](specs/001-subscription-port/tdd/traceability.md#L8-L10)

| Manual AC | Owning unit behavior | What the owner pins |
| --- | --- | --- |
| AC-2 (transaction-id owner fallback) | U2 | `purchase` maps a successful outcome and attributes the entitlement |
| AC-3 (grace / expired / gate) | U5, U8 | clock derivation and snapshot contents |
| AC-4 (`pending` never gates) | U7 | typed failures and the pending mapping |
| AC-5 (`expired` restore) | U4 | `restoreFor` returns restored purchases and re-grants |
| AC-6 (`revoked` verbatim) | U6 | `revoked` preserved and excluded from gates |
| AC-7 (`product_unavailable`) | U11 | store catalog gating and exactly-once scripting |
| AC-8 (scripted error consumed once) | U11 | same |
| AC-9 (idempotent restore + finish) | U3, U11 | idempotent finish log, unmodifiable restore view |

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L16-L23), [spec.md](specs/001-subscription-port/spec.md#L75-L77)

Only AC-1 was deemed automatable end-to-end, and its automation is not a wrapper: the acceptance subject is **composed** against the feature's unit subjects by the generation pipeline (`zfa tdd compose A1`), which is why `a1_subject.dart` imports `u1_subject.dart` … `u11_subject.dart` as anchors and merely references them. The composed scenario's real green transition lands when those anchors carry business logic — the test file itself is immutable once generated.

Sources: [a1_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/a1_subject.dart#L1-L30), [a1_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/a1_subject.dart#L49-L68)

## The Test List: Behavior IDs, Traces and Routing Provenance

`test-list.md` is the plan in three lanes. The **outer loop** holds one acceptance behavior per acceptance criterion (A1, traces AC-1). The **widget lane** holds UI scenarios asserted through a `testWidgets` pair, tagged by a finder-kind taxonomy (presence, absence, route-outcome, enabled-state, sequence, or `none`) — and it is **empty**, which is itself a recorded fact, not an omission. The **inner loop** holds one unit behavior per functional requirement, U1…U11, each tracing to its FR.

Sources: [test-list.md](specs/001-subscription-port/tdd/test-list.md#L3-L36)

| Lane | Ids | Count | Traces | State column |
| --- | --- | --- | --- | --- |
| Acceptance | A1 | 1 | AC-1 | PENDING |
| Widget | — | 0 | — | (no rows) |
| Unit | U1…U11 | 11 | FR-001…FR-011 | PENDING |

Sources: [test-list.md](specs/001-subscription-port/tdd/test-list.md#L7-L36), [ui-ledger.md](specs/001-subscription-port/tdd/ui-ledger.md#L1-L5)

Two structural details matter for advanced readers. First, the `state` column in the markdown is a **plan-time snapshot** — every row reads `PENDING` — while the live state lives in `run-state.json` and the receipts; the template is explicit that the list is rewritten as the plan evolves and the log is what gets audited. Second, the **routing provenance** block records, per behavior, that the lane assignment came from the *labeled legacy fallback* ("legacy description classifier matched") rather than a declared marker, and it names the exact remediation: add `**Type**: acceptance` to the scenario, or trace the FR to a declared contract row. The `Key entities` table is present but empty (`Entitlement` with no fields), which is the honest state for a spec that declares no entity contract rows.

Sources: [test-list.md](specs/001-subscription-port/tdd/test-list.md#L38-L59), [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L67-L95)

## From Behavior ID to Runnable Test Name: The Artifacts Chain

`artifacts.json` is the join table between the plan and the filesystem. Each record is one realized behavior and carries the fields a coverage audit needs to re-run the proof mechanically: `behavior_id`, `source_criterion`, `test_path`, `subject_path`, a fully-qualified `runnable_test_name` in the form `<file>::<group>::<test name>`, `test_ownership` / `subject_ownership` (both `created` here, i.e. this feature authored them rather than adopting pre-existing files), and `created_at`.

Sources: [artifacts.json](specs/001-subscription-port/tdd/artifacts.json#L1-L1)

| Behavior | Criterion | Test file | Created (UTC) |
| --- | --- | --- | --- |
| U1 | FR-001, `SubscriptionService.products` | `test/tdd/001-subscription-port/u1_test.dart` | 19:16:04 |
| U2 | FR-002, `SubscriptionService.purchase` | `u2_test.dart` | 19:17:48 |
| U3 | FR-003, `SubscriptionService.finishPurchase` | `u3_test.dart` | 19:19:05 |
| U4 | FR-004, `SubscriptionService.restoreFor` | `u4_test.dart` | 19:20:36 |
| U5 | FR-005, `SubscriptionService.entitlementsFor` | `u5_test.dart` | 19:21:48 |
| U6 | FR-006 | `u6_test.dart` | 19:23:36 |
| U7 | FR-007 | `u7_test.dart` | 19:26:52 |
| U8 | FR-008, `SubscriptionService.snapshotFor` | `u8_test.dart` | 19:29:12 |
| A1 | AC-1 | `a1_test.dart` | 19:53:47 |
| U9 | FR-009 | `u9_test.dart` | 20:10:35 |
| U10 | FR-010 | `u10_test.dart` | 20:10:51 |
| U11 | FR-011 | `u11_test.dart` | 20:11:12 |

Sources: [artifacts.json](specs/001-subscription-port/tdd/artifacts.json#L1-L1)

The generated test files are not the assertions — they are the **honest-red harness**. Each one wraps the subject call in a `try/on UnimplementedError` capture and asserts `isNot(isA<UnimplementedError>())`, so a stub fails as an *assertion* mismatch rather than a thrown error, and the real outcome assertion runs once the subject is implemented. The subject carries the actual `expect`s against the real `SubscriptionService` and `InMemorySubscriptionStore`.

Sources: [u1_test.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart#L1-L43), [u1_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u1_subject.dart#L30-L47)

Around `artifacts.json` sit four supporting ledgers. `run-state.json` is the engine's per-behavior state map (`U9`, `U10`, `U11`, `A1` = `done`; the rest `pending`; `dropped: []`). `run-baseline.json` captures the pre-loop red — `dart test` exiting `1` with A1 as the single failing test. `pass-registry.json` records formatting passes (`dart format lib/`) with the exact file lists and timestamps, which is what the subject-drift gate compares against. `provenance-ledger.json` is the append-only record of every generated file with a `diffHash`, `adapter: gen`, timestamp and `recordedBy: zfa tdd realize`.

Sources: [run-state.json](specs/001-subscription-port/tdd/run-state.json#L1-L18), [run-baseline.json](specs/001-subscription-port/tdd/run-baseline.json#L1-L1), [pass-registry.json](specs/001-subscription-port/tdd/pass-registry.json#L1-L1), [provenance-ledger.json](specs/001-subscription-port/tdd/provenance-ledger.json#L1-L20)

The lane receipts are the terminal verdicts. The engine receipt reports `verdict: green`, `result: complete`, `counts: {total: 12, pending: 0, red: 0, green: 0, done: 12}`, `stopped_at: null`; the skin receipt reports the same verdict over an empty behavior set (`total: 0`), which is how "no UI surface" is proven rather than assumed. `journal.json` mirrors this as a hash-chained sequence of phase entries and ends with a `meta/aggregate` entry in `green` carrying both receipts.

Sources: [04-engine-receipt.json](specs/001-subscription-port/tdd/04-engine-receipt.json#L1-L29), [04-skin-receipt.json](specs/001-subscription-port/tdd/04-skin-receipt.json#L1-L16), [journal.json](specs/001-subscription-port/tdd/journal.json#L2066-L2168)

## The Suite That Actually Runs: 31 Tests

Coverage proof is only as good as the suite behind it. The package ships **31 test cases** across four files, and each file has a distinct evidentiary role.

| File | Tests | Role |
| --- | --- | --- |
| `test/tdd/001-subscription-port/*_test.dart` | 12 | the feature's generated behavior lane (A1 + U1…U11) |
| `test/subscription_test.dart` | 12 | the shipped behavioral suite (products, purchase, restore, clock, snapshot, DI) |
| `test/mock/entitlement/entitlement_mock_contract_test.dart` | 6 | live mock certification (interface + 5 CRUD methods) |
| `test/bootstrap_smoke_test.dart` | 1 | day-zero proof that `dart test` resolves `package:test` |

Sources: [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L22-L250), [entitlement_mock_contract_test.dart](packages/zuraffa_subscriptions/test/mock/entitlement/entitlement_mock_contract_test.dart#L19-L99), [bootstrap_smoke_test.dart](packages/zuraffa_subscriptions/test/bootstrap_smoke_test.dart#L1-L15)

The shipped suite is the reason FR-001 and FR-010 can be marked "already pinned": `products` → *fetches the catalog; unknown ids are absent*; `purchase → entitlement` → four tests covering the active grant, exactly-once `finishPurchase`, `product_unavailable`, and cancellation-without-entitlement; `restore` → one; `state derivation against the clock` → active / gracePeriod / expired; `gate checks + snapshot` → `hasEntitlement` and `snapshotFor` carrying derived entitlements plus the clock; `registerSubscriptionDependencies` → injection honored. The TDD lane then re-proves the same surface with generated, hash-bound subjects.

Sources: [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L22-L120), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L121-L250)

The certification file is the load-bearing preflight for the whole proof: it pins every `EntitlementDataSource` member through the interface type, so removing or re-signaturing any member breaks compilation and turns the certification red. Its receipt (`mock-cert.Entitlement.json`) records `satisfied: true` for `create`, `get`, `getList`, `update`, `delete`, a sandbox of `tests_passed: 5, tests_failed: 0, analyze_errors: 0`, and a `contract_digest`; the copy under `tdd/fixtures/` is byte-identical to the one under `test/mock/entitlement/`.

Sources: [mock-cert.Entitlement.json](specs/001-subscription-port/tdd/fixtures/mock-cert.Entitlement.json#L1-L39), [manifest.json](specs/001-subscription-port/tdd/fixtures/manifest.json#L1-L19)

## Re-Verifying the Proof Yourself

The profile file is the contract for every command the loop and the audit use; it is generated by `zfa setup` and read by the extension rather than guessed. Coverage in the classic sense is available but is *not* the coverage proof — the proof is the trace plus the mutation audit.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L1-L29)

| Purpose | Command |
| --- | --- |
| Full suite | `dart test` |
| Single behavior | `dart test test/tdd/001-subscription-port/u1_test.dart --plain-name "U1 — …"` |
| Whole file | `dart test test/tdd/001-subscription-port/u1_test.dart` |
| Line coverage | `dart test --coverage` then `dart run coverage:format_coverage` |
| Mutation scope | `dart run mutation_test mutation-test.xml -f md -o mutation-test-report` |

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L14-L29), [mutation-test.xml](mutation-test.xml#L1-L22)

The gate that most people never run is the **hash re-check**. `traceability.md` pins `spec-hash: sha256:55e93243…` and states the rule plainly: verify re-checks the hash, and a spec edited after plan is drift — exit 3, re-plan required. The current `spec.md` hashes to `444edd06…`, so the recorded proof is **stale by construction** and a re-plan is required before the next verify. The second gate is the **cert preflight**: `journal.json` contains four `meta/gate` entries with `gate_state: preflight_red` and `result: preflight-refused`, first because the `Entitlement` mock had no receipt at all, then three times because the receipt listed unsatisfied methods — verify refuses to audit a red certification rather than reporting a misleading verdict.

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L3-L11), [journal.json](specs/001-subscription-port/tdd/journal.json#L1764-L1800), [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L37-L60)

## Reading Drift: Five Verifiable Discrepancies

An advanced reader should not treat the proof as a static snapshot. Five discrepancies are directly observable in the repository, and each one teaches something about which layer owns which truth.

| # | Observation | Evidence | Effect |
| --- | --- | --- | --- |
| 1 | Recorded spec hash ≠ current spec hash | `55e93243…` vs `444edd06…` | verify exits 3; re-plan required |
| 2 | Traceability line numbers off by one below line 37 | AC-1 = 36 (exact); AC-2…FR-011 all one less than current | consistent with one line inserted at 37 — the `**Type**: acceptance` marker the routing provenance asks for |
| 3 | `test-list.md` says PENDING for all 12; receipts say 12/12 done | `run-state.json` marks U9/U10/U11/A1 `done` | the markdown is a plan snapshot; machine state is authoritative |
| 4 | Ledgers reference `lib/tdd/…/*_subject.dart`, which no longer exists | subjects now at `test/tdd/001-subscription-port/subjects/` | commit `62850d0` moved them: *package:test is not a lib/ dependency* |
| 5 | `Key entities` and the widget lane are empty | `ui-ledger.md` has a header and no rows | the skin lane is proven empty, not forgotten |

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L5-L11), [test-list.md](specs/001-subscription-port/tdd/test-list.md#L44-L59), [provenance-ledger.json](specs/001-subscription-port/tdd/provenance-ledger.json#L13-L20), [ui-ledger.md](specs/001-subscription-port/tdd/ui-ledger.md#L1-L5)

Discrepancy 2 is the most instructive. The plan recorded AC-1 at line 36 — exactly where it sits today — and every subsequent statement one line earlier than it actually is. That is precisely the fingerprint of a single line inserted at line 37 after planning, and line 37 is `**Type**: acceptance`, the very marker the routing-provenance block recommends adding. The spec was edited after the plan; the traceability table is a faithful record of the pre-edit file. This is why the hash exists: the line numbers are *evidence*, and the hash is the *detector* that tells you the evidence has expired.

Sources: [spec.md](specs/001-subscription-port/spec.md#L34-L39), [test-list.md](specs/001-subscription-port/tdd/test-list.md#L48-L48), [traceability.md](specs/001-subscription-port/tdd/traceability.md#L15-L16)

Discrepancy 4 is the mirror image: the *evidence* is correct and the *paths* are historical. `provenance-ledger.json` and `pass-registry.json` record where files were when `zfa tdd realize` wrote them; the subjects were later relocated under `test/` so the published package does not depend on `package:test` from `lib/`. The ledger is doing its job — it is an append-only record of what happened, not a live index.

Sources: [provenance-ledger.json](specs/001-subscription-port/tdd/provenance-ledger.json#L1-L12), [pass-registry.json](specs/001-subscription-port/tdd/pass-registry.json#L1-L1)

## Where to Go Next

The proof on this page is the *what*; the mechanics of how each red and green was produced are in [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes), which dissects the hash chain and the subject-drift gate that the journal records as `step_error=U1:make outcome=subject-drift`. The *strength* of the proof — whether the tests would actually catch a broken implementation — is measured by mutation testing and covered in [Mutation Testing and the Test Quality Audit](25-mutation-testing-and-the-test-quality-audit). For the anatomy of the requirement ids themselves (AC-n vs FR-nnn, the MUST language, and the inline `(manual: …)` annotations), read [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids). To run the commands in the table above, see [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite); for why the certification preflight can block the whole gate, see [Mock Data Sources and the Mock Certification Contract](21-mock-data-sources-and-the-mock-certification-contract).