This page dissects the three interlocking mechanisms that make the `zuraffa_subscriptions` implementation phase *evidence-driven* rather than *trust-driven*: the **red-green-refactor loop** that the `tdd` spec-kit extension drives, the append-only **cycle log** that records what actually failed before each fix, and the **subject hash** that binds a passing test to the exact shape of the code it exercised. The through-line is a single guarantee — *a test only counts if it was seen failing for the right reason, and green is only certified against the subject the red evidence actually drove.* Everything here is grounded in the extension's templates and commands under `.specify/extensions/tdd/` and the materialized proof for feature `001-subscription-port` under `specs/001-subscription-port/tdd/`.

Sources: [extension.yml](.specify/extensions/tdd/extension.yml#L1-L34), [README.md](.specify/extensions/tdd/README.md#L45-L76)

## The Double Loop: Acceptance Outside, Units Inside

The loop is not a single cycle but two nested cycles, and the distinction is what keeps unit work honest. The **outer loop** is measured in hours and is driven by the feature's acceptance criteria from `spec.md`: one user-visible behavior per criterion, each staying red until the feature works end to end through its real entry point. The **inner loop** is measured in minutes and is driven by the components from `plan.md`: one unit behavior at a time, each taken to green by the smallest change and refactored while green. The playbook states the governing rule plainly — *passing units with a red acceptance test means the units are wrong, not the acceptance test* — which is why every feature starts outside-in with the acceptance test written first and expected to stay red.

Sources: [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L19-L47)

```mermaid
flowchart TD
    A([pick next acceptance behavior]) --> B[write acceptance test]
    B --> R1{{RED: outer loop}}
    R1 --> C[pick next unit behavior]
    C --> D[write one unit test]
    D --> R2{{RED: inner loop}}
    R2 --> G[smallest change]
    G --> G2{{GREEN}}
    G2 --> F[refactor while green]
    F --> G3{{GREEN: suite}}
    G3 --> C
    G3 -. acceptance satisfied .-> G4{{GREEN: outer}}
    G4 --> F2[refactor across units]
    F2 --> H([commit, mark behavior done])
```

The loop begins with a plan, not a test. `/speckit.tdd.plan` derives `tdd/test-list.md` from `spec.md` and `plan.md`, converting acceptance criteria into outer-loop behaviors and functional requirements into inner-loop unit behaviors, each traced to the criterion it serves. In a zuraffa-wired project this derivation is **deterministic** — the command dispatches to `zfa tdd plan "$FEATURE_SLUG"` and the LLM never re-derives what the engine already derived, falling back to hand-derivation only when the engine is absent.

Sources: [speckit.tdd.plan.md](.specify/extensions/tdd/commands/speckit.tdd.plan.md#L5-L52), [test-list.md](specs/001-subscription-port/tdd/test-list.md#L20-L36)

## The Five Steps of One Cycle

Each iteration of the inner loop is a fixed five-step discipline. **Step 1** turns exactly one list item into one runnable test, named after the behavior and asserting the observable result rather than the implementation's shape. **Step 2** runs only that test and demands a *valid red*. **Step 3** makes it pass with the smallest sufficient transformation — obvious implementation, then *fake it*, then *triangulate* — and runs the full suite so green means the new test passes and nothing else broke. **Step 4** refactors only while green and only as behavior-preserving change. The granularity rule bounds the whole cycle to minutes: a red that has been red longer than that was too big a step, and the response is to revert to the last green and split the behavior.

Sources: [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L76-L152), [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L178-L191)

The concept of a *valid red* is the load-bearing one, because a test that fails for the wrong reason proves nothing. A red is valid only when it fails **because the behavior is missing**: an assertion failure showing expected and actual, a deliberate "not implemented" signal from a stub the test drives, or a compile error *only* when the language requires the symbol to exist before the test can run. Every other symptom has a defined, non-negotiable response.

Sources: [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L94-L116)

| Symptom at the red step | What it actually means | Required response |
| --- | --- | --- |
| Assertion failure (expected vs actual) | Behavior is missing — valid red | Record verbatim; proceed to green |
| Deliberate `UnimplementedError` from the stub | Behavior is missing — valid red | Record verbatim; proceed to green |
| Test-file syntax error, bad import, broken fixture | The *test* is broken, not the code | Fix the test, re-run for a real red |
| Test passes on first run | Behavior already exists, or asserts nothing | Deliberate-mutant check; if it exists, mark covered |
| Suite cannot start (missing dep, stale config) | The stack profile is wrong | Fix the profile first |
| Error from an unrelated failing test | Pre-existing breakage | Record the baseline; do not attribute to this cycle |

When a test passes the moment it is written and the behavior is supposed to be new, the playbook prescribes the **deliberate mutant** check: break the implementation in the smallest way that should violate the behavior, confirm the test now fails, then restore the code exactly. If the test still passes with the mutant in place, the test is worthless and must be rewritten. This is the manual, per-behavior analogue of the mutation audit that `/speckit.tdd.verify` runs across changed files.

Sources: [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L122-L126), [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L51-L56)

## Driving the Loop: zfa Delegation and Honest Stops

In a zuraffa-wired repository the loop is not "driven" by the model at all — it is **delegated** to a deterministic engine. `/speckit.tdd.run` first detects the engine (`zfa --version && test -f .zfa.json`), and on `ZFA_OK` dispatches `zfa tdd run "$FEATURE_SLUG" --timeout 25`, where 25 minutes per step is the measured safe ceiling on an Intel Mac. The model's role narrows to two things: fixing the code when the engine stops at an honest red, and handling escape hatches. The command is explicit that the model must *re-dispatch after fixing* and never continue by hand past a gate.

Sources: [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L20-L42), [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L71-L76)

```mermaid
stateDiagram-v2
    [*] --> Detect
    Detect --> Dispatch: ZFA_OK
    Detect --> Fallback: ZFA_MISSING
    Dispatch --> Verdict: zfa tdd run
    Verdict --> Complete: result=complete
    Verdict --> Stopped: result=stopped
    Stopped --> Fix: honest stop
    Fix --> Dispatch: re-dispatch
    Stopped --> Report: exit 2 or 3
    Complete --> TickTasks
    TickTasks --> [*]
    Fallback --> [*]
    Report --> [*]
```

The engine reports a verdict, and each verdict maps to a precise model action. The stops the model is expected to handle are the *honest* ones — a compile-error red (a generator bug to fix without touching assertions), a `make` failure (`generation-error` or `not-certified-red`, where the model writes the smallest change that satisfies the certified-red test), and a `refactor` that went `not-green`. Exit codes 2 and 3 are grammar or contract drift and are reported verbatim, never patched by the loop.

Sources: [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L44-L76)

| Verdict | Meaning | Model action |
| --- | --- | --- |
| `result=complete pending=0 red=0 green=0 done=N` | All behaviors done | Report evidence path; tick `tasks.md` |
| `stopped_at=<behavior>:verify-red` `classification=compile-error` | Generated test won't compile | Fix compile error (escaping/imports) without changing assertions; re-dispatch |
| `stopped_at=<behavior>:make` `outcome=generation-error` / `not-certified-red` | Make path failed | Inspect cycle log; write minimal change to pass the certified-red test; re-dispatch |
| `stopped_at=<behavior>:refactor` `outcome=not-green` / `runner-error` | Suite went red during refactor | Inspect, fix, re-dispatch |
| exit 2 or 3 | Grammar / contract drift | Report verbatim with the fix line |

The `ZFA_MISSING` branch is the LLM-guided fallback, and the run command is emphatic that it must never be used when the engine is available: the deterministic loop is the contract, and its evidence is the only kind `/speckit.tdd.verify` accepts without penalty. Setup records the engine as the profile's source of truth — `single_test` becomes `zfa tdd verify-red <behavior>`, `loop` becomes `zfa tdd run`, `verify` becomes `zfa tdd verify` — with raw `dart`/`flutter` commands appearing only as what the engine itself invokes.

Sources: [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L84-L93), [speckit.tdd.setup.md](.specify/extensions/tdd/commands/speckit.tdd.setup.md#L32-L43), [tdd-profile.md](.specify/memory/tdd-profile.md#L21-L29)

## The Cycle Log: Append-Only Evidence

The cycle log is the feature's evidence ledger, and its defining property is that it is **append only, newest last**. The template is blunt about why the log exists separately from the plan: *a list without a log is a wish, and a log without a log is a diary* — the list is rewritten as the plan evolves, but the log is never edited, and a correction is a new entry that says what it corrects. Every entry's `red` block is the evidence that the test existed and failed before the implementation, and it is precisely this record that `/speckit.tdd.verify` re-checks; a cycle with no red evidence is treated as test-after work.

Sources: [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L161-L169), [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L117-L120)

The log lives at `specs/<feature>/tdd/cycle-log.md` and, in a zuraffa-wired project, mirrors a machine-parseable sibling. The journal schema states the relationship directly: *one feature, one journal … every cycle (engine/skin/meta) appends one entry; `tdd/cycle-log.md` carries the same content as prose.* The journal enumerates its cycle lanes as `engine`, `skin`, and `meta`, its phases as `gate`, `drive`, `aggregate`, `prove`, and `reset`, and its gate states as `green`, `red`, `preflight_red`, and `not_assessed` — the same states the receipts and run-state files use.

Sources: [journal.schema.json](specs/001-subscription-port/tdd/journal.schema.json#L1-L72), [journal.json](specs/001-subscription-port/tdd/journal.json#L1-L44)

Four entry kinds appear in the materialized log, each with a distinct field set and evidentiary purpose. The **red** and **green** entries are the two halves of a single behavior's proof; the **refactor** entry records a behavior-preserving structural change; the **error** entry records an honest stop such as subject-drift.

Sources: [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L5-L76), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L815-L914)

| Kind | Anchor fields | Purpose |
| --- | --- | --- |
| `red` | `classification`, `subject-hash`, `command`, `exit: 1`, verbatim `output` | Proves the test existed and failed for the right reason |
| `green` | `subject-hash`, `command`, `exit: 0`, `generation`, `suite` | Proves the smallest change made it pass with the suite green |
| `refactor` | `command: dart test`, `output` (preflight/re-proof), `actions[]` | Records a behavior-preserving change with the suite re-proven green |
| `error` | `outcome: subject-drift`, `command: zfa tdd make`, certified vs current hash | Records an honest stop the model must resolve, never a silent skip |

A red entry captures the failure verbatim, including the exact `UnimplementedError` that constitutes the honest red. For U1 the recorded actual is `UnimplementedError: subject_u1 not implemented: products(List<String>) -> List<Product>`, and the command is the profile's single-test invocation with `--plain-name`. The green entry for the same behavior records `exit: 0`, `All tests passed!`, `generation: (none)` — meaning the subject was hand-implemented rather than machine-generated — and a `suite: baseline=0 guard=0 new=(none)` accounting line.

Sources: [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L27-L46), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L48-L76)

## Anatomy of an Entry and the Hash Chain

Every entry closes with three fields that turn the log into a tamper-evident structure: `schema: 1`, a `prev-hash`, and a `hash`. The `prev-hash` is `genesis` at the head of each behavior's chain and thereafter equals the immediately preceding entry's hash, so a behavior's entries form a linked chain. U1's red carries `prev-hash: genesis` and `hash: 221f3f09…`; U1's green then carries `prev-hash: 221f3f09…` and its own `hash: 373831f8…`; the subsequent U1 error entries continue that chain (`prev-hash: 373831f8…`, then `9fe4c305…`). A new behavior — U2, U3 — opens a fresh segment rooted at `genesis`, and the standalone refactor entry is its own genesis-rooted segment.

Sources: [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L44-L76), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L860-L914)

```mermaid
flowchart LR
    subgraph U1["U1 chain segment"]
      R["U1 red\nhash 221f3f09"] -->|prev-hash| G["U1 green\nhash 373831f8"]
      G -->|prev-hash| E1["U1 error\nsubject-drift"]
      E1 -->|prev-hash| E2["U1 error\nsubject-drift"]
      E2 -->|prev-hash| R2["U1 red re-drive"]
      R2 -->|prev-hash| G2["U1 green"]
    end
    R -. prev-hash: genesis .-> R
    U2["U2 red\nprev-hash: genesis"] -. new segment .- R
```

The practical consequence is that the log is *append-only and verifiable*: because each entry names its predecessor's hash, inserting, reordering, or silently editing a past entry breaks the chain from that point forward. This is the same discipline the audit relies on when it "re-checks the red evidence against git history rather than taking the log's word for it," and it is why the run command forbids continuing by hand past a gate — a hand-written entry would not be one the engine's chain accounts for.

Sources: [README.md](.specify/extensions/tdd/README.md#L61-L71), [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L71-L72)

## Subject Hashes and the Subject-Drift Gate

A **subject** is the seam the test drives. For each behavior, `zfa tdd gen` emits a stub file — for U1, `subjects/u1_subject.dart` — that declares a contract such as `products(List<String>) -> List<Product>` and initially throws `UnimplementedError` so the test's red is an honest assertion failure rather than a thrown-error class. The **subject hash** is the SHA-256 fingerprint of that subject file's shape at the moment a piece of evidence was captured, and it is recorded on both the red and green entries of a behavior.

Sources: [u1_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u1_subject.dart#L30-L47), [u1_test.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart#L8-L38)

The subject hash is not arbitrary — it is the same `diffHash` the provenance ledger records for the subject file when `zfa tdd realize` materializes it. The ledger entry for `lib/tdd/001-subscription-port/u1_subject.dart` at `18:25:41` carries `diffHash: 38b1718461c1ded93e69e34433f8ceebb30b61fbfa7d17738a8c69f03da395b1`, which is exactly the `subject-hash` on U1's red entry. The companion `artifacts.json` records, per behavior, the `test_path`, `subject_path`, `runnable_test_name`, and `test_ownership`/`subject_ownership` (both `created`), binding the test and subject to the behavior id.

Sources: [provenance-ledger.json](specs/001-subscription-port/tdd/provenance-ledger.json#L29-L36), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L10-L10), [artifacts.json](specs/001-subscription-port/tdd/artifacts.json#L1-L1)

The subject hash's job is **subject-drift detection**. When `zfa tdd make` finds that a target test already passes but the subject file no longer matches the shape the certified green evidence captured, it refuses to certify and stops with `outcome=subject-drift` — because a skip there *would certify green on a subject the red evidence never exercised*, the born-green placeholder class the whole mechanism exists to prevent. The engine prints both fingerprints and a two-way fix.

Sources: [journal.json](specs/001-subscription-port/tdd/journal.json#L64-L72), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L864-L888)

```mermaid
sequenceDiagram
    participant Gen as zfa tdd gen
    participant Red as red evidence
    participant Dev as implementation
    participant Make as zfa tdd make
    Gen->>Red: subject-hash 38b1718… (stub)
    Dev->>Red: implement subject
    Red->>Make: certified green subject-hash 7617ddaa…
    Note over Make: refactor/format changes subject
    Make->>Make: current subject-hash 333c34aa… ≠ certified
    Make-->>Dev: STOP outcome=subject-drift
    Note over Dev: restore (git checkout) OR re-certify (verify-red --re-certify)
```

The U1 lifecycle in the log is the worked example of this gate firing and resolving. The stub's red hash is `38b1718…`; the certified green hash is `7617ddaa…`; after the refactor entry re-hashed the receipted artifacts (`dart format` touched `u1_subject.dart`), the current subject hash became `333c34aa…`, and the next `make` stopped with `subject-drift`, printing `certified green evidence subject-hash: 7617ddaa…` against `current subject-hash: 333c34aa…`. The prescribed fix is either to restore the subject to its certified shape with `git checkout`, or — when the subject was hand-implemented and the passing test genuinely exercises it — to re-certify the transition with `zfa tdd verify-red U1 --re-certify` and re-run make. The log then shows U1 re-driven to a fresh red and green under the new hash.

Sources: [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L843-L914), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L916-L960)

| Stage | Subject-hash | What it proves |
| --- | --- | --- |
| U1 red (stub) | `38b1718…` | The test failed against the unimplemented subject |
| U1 green (certified) | `7617ddaa…` | The test passed against the implemented subject |
| After refactor/format | `333c34aa…` | The subject drifted from the certified shape |
| `make` verdict | `subject-drift` | Refuses to certify green on an unexercised subject |

The refactor entry is the sanctioned way structural change re-hashes the evidence: it records `receipts refreshed: 10 receipted artifact(s) re-hashed (sanctioned refactor provenance, issue #1311)` alongside a `preflight: green` and a `re-proof: green` verdict, then lists the `build`, `format`, and `fix` actions with the files each changed. Because the refactor is behavior-preserving and re-proven green, the re-hashing is legitimate provenance rather than drift — which is exactly the distinction the subject-hash gate is built to draw.

Sources: [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L815-L862)

## Where the Evidence Goes Next

The cycle log is the raw material; the audit is where it is graded. `/speckit.tdd.verify` dispatches `zfa tdd verify`, refuses to audit a red suite (`preflight_red`), and on a green suite runs mutation testing on the changed files — a surviving mutant means a weak test, and the command appends one remediation task per survivor and drives them back through `/speckit.tdd.run` as new behaviors, capped at three passes. The full field-by-field reading of the test list and its coverage proof is covered in [Traceability, Test List and Coverage Proof](24-traceability-test-list-and-coverage-proof); the mutation audit and test-quality rubric in [Mutation Testing and the Test Quality Audit](25-mutation-testing-and-the-test-quality-audit); and the extension/hook wiring and the Dart stack profile in [Spec Kit Extensions and the Dart TDD Profile](26-spec-kit-extensions-and-the-dart-tdd-profile). For the requirement-id grammar that every `criterion` field traces back to, see [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids), and for running the underlying `dart test` commands directly, see [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite).