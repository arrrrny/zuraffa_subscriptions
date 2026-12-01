Spec Kit on its own produces a good specification and then hands it to an agent that writes code and tests in the same breath — the exact moment where the test-first guarantee leaks. This page documents the two mechanisms this monorepo uses to close that gap: the **Spec Kit extension system** that wires extra commands into the spec-kit lifecycle through declarative hooks, and the **Dart TDD profile** that lets one language-agnostic red-green-refactor loop run real, proven `dart test` commands instead of guesses. Read this page to understand how the tooling around `specs/` is registered, when each hook fires, and how the `tdd` extension delegates deterministic work to the `zfa` engine while keeping the LLM honest.

## The Extension Registry: How Tooling Is Registered

Every extension in this repo lives under `.specify/extensions/<id>/` and is declared in two places that must agree. The top-level [.specify/extensions.yml](.specify/extensions.yml#L1-L11) lists the installed set and a global `settings.auto_execute_hooks: true` flag, while [.specify/extensions/.registry](.specify/extensions/.registry#L1-L75) is the machine-readable ledger recording each extension's resolved `version`, `source`, a `manifest_hash`, its `enabled` flag, `priority`, and an `installed_at` timestamp. The registry is the integrity record: the `manifest_hash` pins the exact extension content that was installed, so a drifted manifest is detectable rather than silently trusted. All seven extensions here are `source: local`, `enabled: true`, and share `priority: 10`.

Sources: [extensions.yml](.specify/extensions.yml#L1-L11), [.registry](.specify/extensions/.registry#L1-L75)

The seven installed extensions divide cleanly by responsibility. The table below summarizes each extension's id, version, and the single job it owns — the TDD extension is the subject of the rest of this page, but it composes with the others rather than replacing them.

| Extension | Version | Owns | Depends on |
|-----------|---------|------|------------|
| `git` | 1.0.0 | Branch creation, numbering, auto-commit | git (optional) |
| `gym` | 1.0.0 | Operator warmup, graded exercises, gate | node |
| `tdd` | 1.1.2 | Red-green-refactor loop + evidence | speckit ≥0.11.9 |
| `spec-stats` | 1.2.0 | Portfolio dashboard, TDD rollup | node, git (optional) |
| `bug` | 1.1.0 | Bug assess/fix/verify workflow | tdd commands (optional) |
| `chore` | 1.0.0 | Maintenance chore workflow | gh (optional) |
| `gh-triage` | 1.2.0 | Classify issues, delegate to bug/chore/feature | gh, jq, bug + chore |

Sources: [git/extension.yml](.specify/extensions/git/extension.yml#L3-L16), [gym/extension.yml](.specify/extensions/gym/extension.yml#L3-L16), [tdd/extension.yml](.specify/extensions/tdd/extension.yml#L3-L18), [spec-stats/extension.yml](.specify/extensions/spec-stats/extension.yml#L3-L19), [bug/extension.yml](.specify/extensions/bug/extension.yml#L3-L23), [chore/extension.yml](.specify/extensions/chore/extension.yml#L3-L17), [gh-triage/extension.yml](.specify/extensions/gh-triage/extension.yml#L3-L40)

Composition is explicit, not incidental. The `bug` extension declares `speckit.tdd.setup/plan/run/verify` among its required commands so a TDD-driven fix flows through the same loop, and `gh-triage` declares the full `bug.*` and `chore.*` command sets so it can route a classified issue into the correct workflow. This is the "compose, don't reimplement" principle stated in the TDD README: each extension reads the others' artifacts where they exist rather than duplicating their behavior.

Sources: [bug/extension.yml](.specify/extensions/bug/extension.yml#L17-L23), [gh-triage/extension.yml](.specify/extensions/gh-triage/extension.yml#L21-L40), [tdd/README.md](.specify/extensions/tdd/README.md#L118-L124)

## The Hook Lifecycle: Where TDD Enters the Pipeline

Extensions contribute more than commands — they contribute **hooks** that fire at named points in the spec-kit lifecycle. The `git` extension is the clearest example, registering a `before_*` and `after_*` commit hook for nearly every lifecycle phase (constitution, specify, clarify, plan, tasks, analyze, implement). The TDD extension registers three hooks at the three moments that matter for test-first discipline, and the ordering in [.specify/extensions.yml](.specify/extensions.yml#L20-L75) shows how they interleave with the git auto-commit hooks.

Sources: [extensions.yml](.specify/extensions.yml#L11-L75), [git/extension.yml](.specify/extensions/git/extension.yml#L42-L130)

The diagram below shows the spec-kit lifecycle as a horizontal flow and marks where each TDD hook fires. The critical design decision is that `speckit.tdd.run` fires **`before_implement` with `optional: false`** — it blocks and waits — while `plan` and `verify` are optional prompts that can be declined.

```mermaid
flowchart LR
    A["/speckit.tasks"] -->|"after_tasks<br/>tdd.plan (optional)"| B["tdd/test-list.md"]
    B --> C["/speckit.implement"]
    C -->|"before_implement<br/>tdd.run (BLOCKS)"| D["red→green→refactor<br/>cycle-log.md"]
    D --> E["implement the rest"]
    E -->|"after_implement<br/>tdd.verify (optional)"| F["tdd/verification.md"]
```

The reason `run` is non-optional is documented inline in the extension manifest: spec-kit only waits for a hook whose `optional` flag is `false`, and an optional pre-hook would print its offer while `/speckit.implement` writes the whole feature in the same run — the exact failure the hook exists to prevent. The loop ticks the `tasks.md` tasks it drives, so `/speckit.implement` is left covering only the work that is not a behavior change.

Sources: [tdd/extension.yml](.specify/extensions/tdd/extension.yml#L35-L54), [tdd/README.md](.specify/extensions/tdd/README.md#L54-L59)

## The Dart TDD Profile: One File the Loop Trusts

The loop is language-agnostic by construction: it never assumes an ecosystem, it reads exact commands from a single file, [.specify/memory/tdd-profile.md](.specify/memory/tdd-profile.md#L1-L30), written once per repository and verified by running each command. For this repo the profile records a Dart stack — `dart test` as the runner, `dart analyze` for static analysis, `mutation_test` as the opt-in mutation tool, and coverage via `dart test --coverage`. The machine-readable `Keys` block at the bottom is what the loop substitutes into: `runner: dart`, a `single` command with `{file}` and `{name}` placeholders, a `file` command, a `suite` command, and a `coverage` command.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L1-L30)

A wrong profile is worse than a missing one, and the stack-profile template states why with precision: a single-test command that silently runs nothing turns every red into a false green. That is why `/speckit.tdd.setup` **proves** each command by executing it before writing it down, and why the profile format reserves `{file}`, `{name}`, and `{files}` as the only placeholders. The template's ecosystem reference table lists Dart/Flutter explicitly — `dart test -n "<name>"` for a single test, `--coverage` for coverage, `mutation_test` for mutation, `glados` for property-based — as a starting point that detection always overrides.

Sources: [tdd-stack-profile.md](.specify/extensions/tdd/templates/tdd-stack-profile.md#L1-L9), [tdd-stack-profile.md](.specify/extensions/tdd/templates/tdd-stack-profile.md#L72-L85), [tdd-stack-profile.md](.specify/extensions/tdd/templates/tdd-stack-profile.md#L95-L131)

## The TDD Extension: Four Commands, One Deterministic Engine

The `tdd` extension (v1.1.2, requiring speckit ≥0.11.9) provides exactly four commands, each mapped to one phase of the loop. What makes this repo's copy distinctive is that every command is **zfa-delegating**: it first runs an engine-detection probe, and only falls back to LLM-guided work when the `zfa` engine is absent. The probe is identical across all four commands — `zfa --version` plus a `.zfa.json` presence check that prints `ZFA_OK` or `ZFA_MISSING`.

Sources: [tdd/extension.yml](.specify/extensions/tdd/extension.yml#L13-L33), [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L20-L28)

| Command | Phase | zfa delegation | Writes |
|---------|-------|----------------|--------|
| `speckit.tdd.setup` | once | records zfa as engine | `.specify/memory/tdd-profile.md`, constitution |
| `speckit.tdd.plan` | after tasks | `zfa tdd plan <slug>` | `tdd/test-list.md`, reorders `tasks.md` |
| `speckit.tdd.run` | before implement | `zfa tdd run <slug> --timeout 25` | tests, source, `tdd/cycle-log.md` |
| `speckit.tdd.verify` | after implement | `zfa tdd verify --feature <slug>` | `tdd/verification.md`, remediation tasks |

Sources: [speckit.tdd.setup.md](.specify/extensions/tdd/commands/speckit.tdd.setup.md#L27-L48), [speckit.tdd.plan.md](.specify/extensions/tdd/commands/speckit.tdd.plan.md#L39-L53), [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L35-L42), [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L31-L35)

The delegation contract is strict: the LLM never re-derives what zfa already derives, and never re-drives what zfa drives. The diagram below shows the decision every command makes at Step 0, and the narrow lane the LLM occupies on each branch.

```mermaid
flowchart TD
    P["Step 0: zfa --version && .zfa.json"] --> Q{ZFA_OK?}
    Q -->|"yes"| R["Deterministic dispatch<br/>zfa tdd plan/run/verify"]
    R --> S["LLM: interpret verdict,<br/>fix honest stops, tick tasks"]
    Q -->|"no (ZFA_MISSING)"| T["Fallback path<br/>LLM-guided loop"]
    S --> U["verify accepts zfa evidence<br/>without penalty"]
    T --> V["verify treats as<br/>test-after / penalty"]
```

Sources: [speckit.tdd.plan.md](.specify/extensions/tdd/commands/speckit.tdd.plan.md#L17-L27), [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L44-L76), [speckit.tdd.verify.md](.specify/extensions/tdd/commands/speckit.tdd.verify.md#L37-L67)

The `run` command's "honest stop" handling is the clearest expression of the division of labor. When zfa stops at `verify-red` with `classification=compile-error`, the LLM fixes the compile error **without changing the test's assertions**; when zfa stops at `make` with `not-certified-red`, the LLM writes the smallest change that makes the certified-red test pass — the TDD "smallest change" step. After any fix the rule is to re-dispatch, never to continue by hand past a gate.

Sources: [speckit.tdd.run.md](.specify/extensions/tdd/commands/speckit.tdd.run.md#L53-L76)

## The Four Templates: The Loop's Shared Vocabulary

The extension ships four templates under `templates/` that define the artifacts and the discipline. They are the contract that `plan`, `run`, and `verify` all read and write against, and they are what make the loop reproducible across sessions and across ecosystems.

| Template | Defines | Consumed by |
|----------|---------|-------------|
| `tdd-stack-profile.md` | profile format, detection order, ecosystem table | `setup`, every command |
| `tdd-loop-playbook.md` | the 5-step loop, valid-red rules, granularity | `run`, `verify` |
| `tdd-test-list-template.md` | test-list + cycle-log format, behavior states | `plan`, `run` |
| `tdd-test-quality-rubric.md` | smell catalogue, mutation, verdict | `verify` |

Sources: [tdd-stack-profile.md](.specify/extensions/tdd/templates/tdd-stack-profile.md#L1-L9), [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L1-L17), [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L1-L10), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L1-L12)

The **loop playbook** carries the whole discipline in two ideas: the test list is the plan, and a test only counts if it can fail. It defines the double loop — an outer acceptance loop measured in hours and an inner unit loop measured in minutes — and enumerates what counts as a *valid red* versus a broken test, a test that passes on first run, or a pre-existing failure. The **test-list template** separates the mutable plan (`test-list.md`, rewritten as the plan evolves) from the append-only evidence (`cycle-log.md`, what `verify` audits), and defines the behavior state machine `PENDING → RED → GREEN → DONE` plus `BASELINE`, `BLOCKED`, and `DROPPED`.

Sources: [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L19-L47), [tdd-loop-playbook.md](.specify/extensions/tdd/templates/tdd-loop-playbook.md#L94-L126), [tdd-test-list-template.md](.specify/extensions/tdd/templates/tdd-test-list-template.md#L67-L96)

The **quality rubric** is the standard `verify` grades against, and it fails closed. It answers five questions in order — did tests come first, do they assert behavior, would they catch a bug, is every requirement covered, are the tests worth keeping — and it cross-checks three independent evidence sources: the cycle log (self-reported), git history (ordering), and the files as they stand (what they assert today). When the log claims a red that history contradicts, history wins. The rubric's verdict table (`PASS`, `PASS_WITH_GAPS`, `FAIL`, `BLOCKED`) makes missing evidence a non-pass rather than a default pass.

Sources: [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L14-L29), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L31-L44), [tdd-test-quality-rubric.md](.specify/extensions/tdd/templates/tdd-test-quality-rubric.md#L189-L200)

## Grounding in the Real Feature: 001-subscription-port

The abstractions above are not hypothetical — they are already applied to the `001-subscription-port` feature. Its [test-list.md](specs/001-subscription-port/tdd/test-list.md#L1-L36) opens with one outer-loop acceptance behavior `A1` traced to `AC-1`, a widget-behavior section for UI scenarios, and eleven inner-loop unit behaviors `U1`–`U11` each traced to a functional requirement `FR-001`–`FR-011` (for example `U5` → the injectable-clock entitlement derivation, `U7` → typed store-failure mapping). A "Routing provenance" block records, per behavior, that the legacy description classifier matched and what marker to add to migrate off the fallback.

Sources: [test-list.md](specs/001-subscription-port/tdd/test-list.md#L1-L36), [test-list.md](specs/001-subscription-port/tdd/test-list.md#L44-L59)

The [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L1-L40) is the append-only evidence in action. Its first entry, `Cycle: U1 (red)`, records the behavior, a `classification: assertionFailure`, a `subject-hash`, the exact `dart test ... --plain-name` command, `exit: 1`, and the verbatim failure output showing `UnimplementedError: subject_u1 not implemented`. That `red` block is precisely the evidence `verify` re-checks against git history — a cycle with no recorded red is treated as test-after work.

Sources: [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L1-L40)

## Where to Go Next

The extension and profile layer sits beneath the day-to-day TDD practice, so the natural next reads are the pages that show the loop's output and its quality proof. Continue with [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes) to see how a cycle is executed and recorded, then [Traceability, Test List and Coverage Proof](24-traceability-test-list-and-coverage-proof) for how criteria reach tests, and [Mutation Testing and the Test Quality Audit](25-mutation-testing-and-the-test-quality-audit) for how `verify` grades test strength. For the fleet-level rules that govern how this tooling is operated day to day, see [Fleet Agent Rules: Misfire Protocol, PR Pool and Dependency Locking](28-fleet-agent-rules-misfire-protocol-pr-pool-and-dependency-locking).