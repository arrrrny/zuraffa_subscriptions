The single source of truth for what this package must do is not a code comment or a README promise — it is a **structured, machine-readable specification** at `specs/001-subscription-port/spec.md`. This page teaches you to read that contract the way the tooling reads it: section by section, requirement ID by requirement ID, and then trace each ID forward into the behaviors and tests that enforce it. By the end you will understand why an `FR-###` is a promise, why an `AC-#` is a scenario, why a `U#` is a unit of proof, and how a single hash keeps the whole chain honest against drift.

Sources: [spec.md](specs/001-subscription-port/spec.md#L1-L16)

## The Spec as a Machine-Readable Contract

A conventional spec is prose a human reads once. This spec is a **contract a deterministic engine parses**. The header block declares a `Template Version` of `zuraffa-1.0`, and the TDD tooling treats that version as a parseable grammar: when the version drifts, the engine refuses to plan and exits with a template-drift code rather than guessing. The specification is therefore written with two audiences in mind at once — the intermediate developer reading for intent, and the `zfa tdd` engine reading for structure. Every convention you are about to learn exists because a parser depends on it, not because a style guide prefers it.

Sources: [spec.md](specs/001-subscription-port/spec.md#L11-L16), [speckit.tdd.plan.md](.specify/extensions/tdd/commands/speckit.tdd.plan.md#L45-L53)

The contract is anchored to a **content hash**. The traceability artifact records `spec-hash: sha256:55e9324…` alongside counts of statements, automated behaviors, and manual declarations, and the tooling re-checks that hash on every verify: a spec edited after the plan was derived is treated as drift, not as a harmless edit. This is the mechanism that makes the document a *contract* rather than a *suggestion* — the moment the prose changes, the derived test plan is invalidated and must be re-derived.

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L5-L11)

## Anatomy of the Spec: The Mandatory Sections

The spec is not free-form. It is a fixed sequence of sections, several of them marked *(mandatory)*, each answering a distinct question about the behavioral surface. Reading them in order mirrors the reasoning the engine performs when it derives a test list: *who is affected* → *what is promised* → *what the API looks like* → *what data flows* → *how success is measured* → *what is deliberately excluded*.

The diagram below shows how a single requirement travels from the prose sections, through the derived test list, into the append-only evidence log — the three artifacts that together form the behavioral contract.

```mermaid
flowchart TD
    subgraph SPEC["spec.md — the contract"]
        US["User Scenarios & Testing<br/>(AC-# acceptance criteria)"]
        REQ["Requirements<br/>(FR-### functional)"]
        API["API Surface Contracts"]
        KE["Key Entities"]
        SC["Success Criteria<br/>(SC-# measurable)"]
        AS["Assumptions"]
    end
    subgraph PLAN["tdd/test-list.md — the plan"]
        A["A# acceptance behaviors"]
        U["U# unit behaviors"]
    end
    subgraph LOG["tdd/cycle-log.md — the evidence"]
        C["red / green cycles<br/>(criterion + subject-hash)"]
    end
    US -->|one A# per AC| A
    REQ -->|one U# per FR| U
    A --> C
    U --> C
    REQ -.->|every FR pinned by ≥1 behavior| SC
```

The table below is your reading map. Each section carries a specific kind of requirement ID, and each ID prefix is consumed by a specific downstream artifact.

| Section | Marked | ID scheme | Question it answers | Consumed by |
| --- | --- | --- | --- | --- |
| User Scenarios & Testing | mandatory | `AC-#` | Who is affected and what must be observable | Outer-loop `A#` behaviors |
| Requirements | mandatory | `FR-###` | What the system MUST do | Inner-loop `U#` behaviors |
| API Surface Contracts | optional | — | What the callable surface looks like | Implementation & adapters |
| Key Entities | conditional | — | What data flows through | Domain model & JSON |
| Success Criteria | mandatory | `SC-#` | How completion is measured | Audit gate |
| Assumptions | optional | — | What is deliberately out of scope | Future specs |

Sources: [spec.md](specs/001-subscription-port/spec.md#L18-L192), [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L67-L96)

## The Requirement ID Taxonomy

Four ID families live in this contract, and confusing them is the most common reading mistake. The first three are authored directly in `spec.md`; the fourth is *derived* by the engine and never appears in the spec prose.

| Prefix | Origin | Example | Cardinality rule | Where it lives |
| --- | --- | --- | --- | --- |
| `FR-###` | Authored | `FR-005` | One per functional requirement | `spec.md` Requirements |
| `AC-#` | Authored | `AC-1` | One per numbered acceptance scenario | `spec.md` User Scenarios |
| `SC-#` | Authored | `SC-1` | One per measurable outcome | `spec.md` Success Criteria |
| `A#` / `U#` | Derived | `A1`, `U5` | One `A#` per `AC-#`; one `U#` per `FR-###` | `tdd/test-list.md` |

The derivation is rigid: **eleven functional requirements (`FR-001`–`FR-011`) become eleven unit behaviors (`U1`–`U11`)**, and **nine acceptance scenarios (`AC-1`–`AC-9`) collapse to a single automated outer-loop behavior (`A1`)** because only one scenario carries the machine-readable `**Type**: acceptance` marker while the rest are annotated as manual. That asymmetry is intentional and is explained in the reading-conventions section below.

Sources: [spec.md](specs/001-subscription-port/spec.md#L36-L142), [test-list.md](specs/001-subscription-port/tdd/test-list.md#L7-L36)

The IDs are **stable and never renumbered**. The template is explicit that ids are never reused or renumbered because the cycle log references them, and that a gap in the numbering is normal once a behavior is dropped. This is why `run-state.json` can track each behavior by a bare key like `U9: done` without ambiguity — the identifier is a permanent handle, not a positional index.

Sources: [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L67-L76), [run-state.json](specs/001-subscription-port/tdd/run-state.json#L3-L16)

## Reading the MUST Language

The Requirements section is written in a disciplined **normative verb** vocabulary. `MUST` marks a hard obligation the implementation is contractually bound to satisfy; `MAY` marks a permitted extension the caller can opt into. This is not emphasis — it is the signal the engine and the audit use to separate a required behavior from an optional one. When you read `FR-005`, the phrase "callers **MAY** pass a custom one" tells you the grace window is a parameter with a default, not a second required behavior; the surrounding `MUST` clauses ("before `expiresAt` → `active`") are the obligations a test must pin.

Sources: [spec.md](specs/001-subscription-port/spec.md#L104-L110)

Each `FR` is a single, testable sentence with a concrete, observable outcome — an exact id format (`ent-<transactionId>`), an exact mapping (`purchased`/`restored` → `EntitlementState.active`), or an exact exclusion (`revoked` excluded from `activeProductIds`). This precision is what lets one `FR` map to exactly one `U#` behavior: the requirement is already shaped like an assertion. The `criterion` field in the cycle log confirms the binding, recording `criterion: FR-001, SubscriptionService.products` for behavior `U1` and `criterion: FR-002, SubscriptionService.purchase` for `U2`.

Sources: [spec.md](specs/001-subscription-port/spec.md#L83-L95), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L5-L14)

Two `FR`s carry an explicit scope annotation — `FR-001` and `FR-010` are marked *"Already pinned by the shipped suite — out of this feature's additive scope."* This is a reading signal, not an omission: the requirement is real and traceable (`U1` and `U10` exist and are automated), but the feature is not re-proving it from scratch. When you audit coverage, treat these as satisfied-by-baseline rather than as gaps.

Sources: [spec.md](specs/001-subscription-port/spec.md#L83-L86), [spec.md](specs/001-subscription-port/spec.md#L132-L136)

## From Requirement IDs to Behaviors: The Trace

The bridge between the authored contract and the executable proof is `tdd/traceability.md`. It is a coverage table with one row per requirement statement, and it is the artifact you read to answer "is every promise actually tested?" The header counts tell the story at a glance: **20 statements, 12 automated, 8 manual, 0 open gaps.** Each row binds a requirement ID to a line number in the spec, the verbatim statement text, the behavior that covers it, and a status of `automated` or `manual`.

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L1-L34)

The `behavior` column is where the two ID families meet. Every `FR-###` row points to a `U#` (for example `FR-005 → U5`), and the `AC-#` rows either point to an automated `A#` or declare a `manual (owner: unit behavior U#)` fallback. That fallback is the key reading insight: an acceptance scenario with no automated outer-loop test is not untested — it is *covered by a named unit behavior* that the manual annotation points you to. `AC-3`, for instance, is manual with owners `U5 and U8`, meaning the grace-window scenario is proven through the clock-derivation and snapshot units rather than through a dedicated acceptance test.

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L13-L34)

The `test-list.md` then re-expresses the same mapping from the behavior's point of view. Its inner-loop table lists `U1`–`U11` with a `traces` column pointing *back* to the `FR` each serves, and its routing-provenance block records how each behavior was classified into the unit lane. This bidirectionality — spec → behavior in traceability, behavior → spec in the test list — is what makes the contract navigable in both directions.

Sources: [test-list.md](specs/001-subscription-port/tdd/test-list.md#L20-L59)

## The Drift Guard: Spec Hash and Re-Plan

Because the test list is *derived* from the spec, editing the spec silently invalidates the plan. The contract defends against this with the `spec-hash` recorded in the traceability frontmatter. The tooling's own description states the rule plainly: verify re-checks the hash, and a spec edited after plan is drift — exit code 3, re-plan required. In practice this means you cannot quietly strengthen or weaken a requirement and expect the existing tests to keep certifying it; the hash mismatch forces a deliberate re-derivation.

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L3-L11), [speckit.tdd.plan.md](.specify/extensions/tdd/commands/speckit.tdd.plan.md#L45-L53)

The exit-code table in the plan command is the operator's guide to reading a failed derivation: `0` means the plan was written, `1` means derivation stopped on an honest gap, `2` means a grammar/parse error in the spec, and `3` means template-version drift. When you see a non-zero exit, the correct response is to read the offending line and fix the *spec*, never to paper over the gap — the deterministic engine is the contract, and the fallback LLM path is explicitly forbidden when `zfa` is available.

Sources: [speckit.tdd.plan.md](.specify/extensions/tdd/commands/speckit.tdd.plan.md#L45-L84)

## Reading Conventions and Inline Annotations

Three inline annotation styles appear inside the prose, and each is a machine- or human-directed signal you must read correctly. The `**Type**: acceptance` marker on an acceptance scenario is the routing signal that promotes it into an automated outer-loop `A#` behavior; scenarios lacking it fall back to the legacy classifier and are routed as manual with a unit-behavior owner. The parenthetical `(manual: unit behavior U#)` annotations are cross-references telling you exactly which unit proves a scenario that has no acceptance test of its own. And the `*(Already pinned … out of additive scope)*` note marks requirements satisfied by the pre-existing baseline suite.

Sources: [spec.md](specs/001-subscription-port/spec.md#L36-L38), [test-list.md](specs/001-subscription-port/tdd/test-list.md#L44-L59)

The `draft-spec.md` beside the approved `spec.md` is a related reading artifact: it is the pre-approval snapshot of the same contract, and comparing the two shows that the requirement IDs and their text are preserved verbatim into the approved version — the IDs are assigned at draft time and survive approval unchanged, which is precisely why they can serve as stable handles across the whole TDD lifecycle.

Sources: [draft-spec.md](specs/001-subscription-port/tdd/draft-spec.md#L78-L142), [spec.md](specs/001-subscription-port/spec.md#L79-L142)

A final reading tip: the `Success Criteria` section is written as the *acceptance test for the process itself*. `SC-1` requires every `FR` to be pinned by at least one behavior driven red→green with receipts in `tdd/`; `SC-2` requires a green full suite; `SC-3` requires the README's advertised flow to pass as written. When you finish reading the contract, these three criteria are the checklist that tells you the contract has been *honored*, not merely *written*.

Sources: [spec.md](specs/001-subscription-port/spec.md#L175-L184)

## Where to Go Next

Now that you can read the contract and its requirement IDs, follow the same IDs into the evidence that enforces them. Read [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes) to see how each `U#` produces a recorded red and green, then [Traceability, Test List and Coverage Proof](24-traceability-test-list-and-coverage-proof) for the full coverage argument, and [Mutation Testing and the Test Quality Audit](25-mutation-testing-and-the-test-quality-audit) to learn how the audit proves the tests actually bite. For the tooling that parses this grammar, see [Spec Kit Extensions and the Dart TDD Profile](26-spec-kit-extensions-and-the-dart-tdd-profile).