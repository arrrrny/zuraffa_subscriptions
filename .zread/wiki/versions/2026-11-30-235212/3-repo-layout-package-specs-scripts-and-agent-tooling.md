This page is the repository map for `zuraffa_subscriptions`. It explains where the publishable Dart package lives, where the behavioral contract and TDD evidence are stored, which shell scripts automate release work, and which files configure agent behavior. The goal is orientation: after reading this page, a beginner should know which directory to open for product code, tests, specifications, release automation, or agent rules without confusing those responsibilities.

## Repository Map
The repository is a small monorepo with four main ownership areas. `packages/zuraffa_subscriptions` is the actual Dart package consumed by apps. `specs/001-subscription-port` is the spec-driven development record for the subscription behavior. `scripts` contains release-only shell automation. `.specify` plus `AGENTS.md` contain agent and Spec Kit workflow configuration.

```mermaid
flowchart TD
    ROOT["Repository root"]

    ROOT --> PKG["packages/zuraffa_subscriptions"]
    ROOT --> SPECS["specs/001-subscription-port"]
    ROOT --> SCRIPTS["scripts"]
    ROOT --> AGENT["AGENTS.md"]
    ROOT --> SPECIFY[".specify"]

    PKG --> LIB["lib: public package code"]
    PKG --> TEST["test: automated behavior checks"]
    PKG --> EX["example: Flutter demo app"]
    PKG --> PUBSPEC["pubspec.yaml: package identity"]

    SPECS --> SPEC["spec.md: behavioral contract"]
    SPECS --> TDD["tdd: plans, logs, receipts, ledgers"]

    SCRIPTS --> PREP["prepare_for_publish.sh"]
    SCRIPTS --> PUB["publish.sh"]
    SCRIPTS --> MERGE["push_to_master.sh"]

    SPECIFY --> EXT["extensions: workflow manifests"]
    SPECIFY --> MEM["memory: verified test commands"]
```

The top-level README confirms that the repository describes itself as a monorepo whose package is the app-facing subscription suite, while StoreKit 2 and Play Billing adapters are expected as future federated sibling packages rather than directories that already exist here. The package README and root README both point readers to `specs/` for the pinned behavioral contract, which means the spec directory is part of the repository’s source of truth, not disposable documentation.

Sources: [README.md](README.md#L1-L22), [packages/zuraffa_subscriptions/README.md](packages/zuraffa_subscriptions/README.md#L1-L34)

## The Publishable Package
The only publishable package in this checkout is `packages/zuraffa_subscriptions`. Its `pubspec.yaml` declares the package name, semantic version, Dart SDK constraint, runtime dependencies, development dependencies, repository metadata, topics, and a fleet-wide `xml` dependency override. This is the file to inspect first when answering “what package is shipped?” or “which dependencies does the package declare?”

| Path | Responsibility | Beginner mental model |
| --- | --- | --- |
| `packages/zuraffa_subscriptions/pubspec.yaml` | Package identity and dependency contract | The package’s public manifest |
| `packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart` | Public export barrel | The package’s front door |
| `packages/zuraffa_subscriptions/lib/src` | Implementation and generated code | The internal engine room |
| `packages/zuraffa_subscriptions/test` | Automated checks | Executable proof |
| `packages/zuraffa_subscriptions/example` | Flutter demo application | A runnable consumer |
| `packages/zuraffa_subscriptions/build.yaml` | Code generation configuration | Builder instructions |
| `packages/zuraffa_subscriptions/dart_test.yaml` | Test-runner defaults | Test execution policy |

The public library file is intentionally small: it exports the store port, in-memory store, enums, entities, and subscription service. That makes `lib/zuraffa_subscriptions.dart` the safest starting point for a new contributor who wants to know what consumers can import from `package:zuraffa_subscriptions/zuraffa_subscriptions.dart`.

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L1-L38), [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L1-L28)

Inside `lib/src`, the repository separates domain contracts, data implementations, dependency injection, use cases, and the service layer. A beginner does not need to understand every layer to navigate the repository, but the directory names provide reliable landmarks: `domain` contains contracts and entities, `data` contains store and repository implementations, `di` contains composition roots and bindings, and `subscription_service.dart` is the app-facing service implementation.

Sources: [lib/src tree](packages/zuraffa_subscriptions/lib/src), [subscription service export](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

The package also includes generated-code boundaries. `build.yaml` enables `zorphy:zorphy`, `json_serializable`, and `source_gen:combining_builder` for files under `lib/src/**` and `test/**`. This explains why some entity folders contain both handwritten-looking source files and sibling `.g.dart` or `.zorphy.dart` files.

Sources: [build.yaml](packages/zuraffa_subscriptions/build.yaml#L1-L20), [generated entity tree](packages/zuraffa_subscriptions/lib/src/domain/entities)

## Tests and the Example App
Tests live in `packages/zuraffa_subscriptions/test`. The directory contains a bootstrap smoke test, the main subscription behavior test, mock contract checks under `test/mock`, and feature-mapped TDD tests under `test/tdd/001-subscription-port`. This layout lets a newcomer distinguish general package tests from tests generated or organized by the TDD workflow.

| Test area | What it proves | Where to look |
| --- | --- | --- |
| Bootstrap smoke | The pure Dart test runner is wired | `test/bootstrap_smoke_test.dart` |
| Main subscription suite | Purchase, restore, entitlement, snapshot, and error behavior | `test/subscription_test.dart` |
| Mock contract | Mock data source certification | `test/mock/entitlement` |
| Feature TDD suite | Behavior IDs mapped to spec requirements | `test/tdd/001-subscription-port` |

The bootstrap test explicitly says it is generated by `zfa tdd init` and proves that `dart test` can resolve `package:test` and run a baseline assertion. The main test imports the public package and exercises the same service-level flow that application code uses, which makes it useful executable documentation.

Sources: [bootstrap_smoke_test.dart](packages/zuraffa_subscriptions/test/bootstrap_smoke_test.dart#L1-L16), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L1-L62)

The example app is not published. Its `pubspec.yaml` sets `publish_to: none` and depends on the parent package by relative path. That makes `example` a local Flutter consumer: it demonstrates the package API without becoming another release artifact.

Sources: [example/pubspec.yaml](packages/zuraffa_subscriptions/example/pubspec.yaml#L1-L27)

The example README describes the demo as an Android, iOS, and macOS application that browses a catalog, purchases, finishes transactions, restores, and displays entitlement snapshots. Its `lib/main.dart` seeds an `InMemorySubscriptionStore`, registers dependencies, constructs `SubscriptionService`, and calls the public API from Flutter widgets. For repository orientation, the important point is that `example` is where UI integration is demonstrated, while `lib` and `test` are where package behavior is implemented and verified.

Sources: [example/README.md](packages/zuraffa_subscriptions/example/README.md#L1-L28), [example/lib/main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L1-L43)

## Specs and TDD Evidence
The `specs` directory contains the behavioral contract for the repository’s first feature, `001-subscription-port`. `spec.md` defines the feature status, user scenarios, functional requirements, API surface contracts, key entities, success criteria, and assumptions. It is the human-readable contract that tests and implementation are expected to satisfy.

Sources: [spec.md](specs/001-subscription-port/spec.md#L1-L34), [spec.md requirements](specs/001-subscription-port/spec.md#L79-L143)

The `specs/001-subscription-port/tdd` directory contains the machine-readable and reviewable TDD trail. `test-list.md` maps acceptance and unit behaviors to requirement IDs. `traceability.md` records coverage proof and a spec hash. `cycle-log.md` records red and green cycles with commands, exit codes, subject hashes, and output. JSON ledgers such as `journal.json`, `artifacts.json`, `pass-registry.json`, and receipt files preserve structured evidence for tooling.

| File | Purpose |
| --- | --- |
| `spec.md` | Approved behavioral contract |
| `tdd/test-list.md` | Behavior list and requirement mapping |
| `tdd/traceability.md` | Requirement-to-behavior coverage proof |
| `tdd/cycle-log.md` | Append-only red/green evidence |
| `tdd/journal.json` | Structured cycle history |
| `tdd/artifacts.json` | TDD artifact records |
| `tdd/pass-registry.json` | Passing subject/file registry |
| `tdd/*-receipt.json` | Engine or skin receipts |

The root `mutation-test.xml` is also quality evidence, but it is not part of the package. It scopes mutation testing to production files pinned by the feature and runs the package test suite from `packages/zuraffa_subscriptions`. This reinforces the repository boundary: mutation configuration sits at the root because it describes the whole evidence workflow, while the code under test lives inside the package.

Sources: [test-list.md](specs/001-subscription-port/tdd/test-list.md#L1-L36), [traceability.md](specs/001-subscription-port/tdd/traceability.md#L1-L34), [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L1-L17), [mutation-test.xml](mutation-test.xml#L1-L22)

## Scripts and Release Ownership
The `scripts` directory contains three Bash scripts. They are release-oriented and should not be confused with application code or test tooling. `prepare_for_publish.sh` creates a `publish-<version>` branch, validates semver, updates the package version, propagates a root changelog entry, and commits the preparation. `publish.sh` checks pub.dev for an existing version, runs a dry-run publish, publishes the package, and waits for propagation. `push_to_master.sh` merges the publish branch into `master`, tags the version, pushes, and optionally deletes the publish branch.

| Script | Main action | Safety or ordering detail |
| --- | --- | --- |
| `prepare_for_publish.sh` | Prepare release branch and package metadata | Requires clean worktree and semver `X.Y.Z` |
| `publish.sh` | Publish package to pub.dev | Runs dry-run before forced publish |
| `push_to_master.sh` | Merge, tag, and push release branch | Confirms unless `-f` is passed |

`PUBLISH.md` documents the intended sequence: write release notes at the top of the root `CHANGELOG.md`, run `prepare_for_publish.sh`, push the publish branch, run `publish.sh`, then run `push_to_master.sh -f`. It also states that the behavioral contract and mutation audit remain at the repo root and are not touched by the publish pipeline.

Sources: [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L1-L31), [publish.sh](scripts/publish.sh#L1-L28), [push_to_master.sh](scripts/push_to_master.sh#L1-L23), [PUBLISH.md](PUBLISH.md#L14-L34)

## Agent Tooling and Spec Kit Extensions
Agent behavior has two layers. `AGENTS.md` is the repository-level policy file. It begins with a fleet pointer, then defines repository-specific hard rules such as the Zuraffa misfire protocol, forklift-owned PR handling, dependency locking, `/tmp` clone discipline, test concurrency limits, and dependency-bump expectations. A beginner should treat this file as operating constraints for automated contributors, not as package documentation.

Sources: [AGENTS.md](AGENTS.md#L1-L36), [AGENTS.md PR rules](AGENTS.md#L39-L81), [AGENTS.md dependency rules](AGENTS.md#L83-L133)

The `.specify` directory is the local Spec Kit control plane. `.specify/extensions.yml` lists installed extensions and wires hooks around Spec Kit lifecycle events. The TDD hook is mandatory before implementation, while Git, GYM, and commit hooks are optional or event-specific depending on the lifecycle stage. This means `.specify/extensions.yml` is the effective composition point for agent workflow behavior in this repository.

Sources: [.specify/extensions.yml](.specify/extensions.yml#L1-L49), [.specify/extensions.yml hooks](.specify/extensions.yml#L76-L200)

| Extension | Role in repository tooling |
| --- | --- |
| `tdd` | Turns specifications into test lists, drives red-green-refactor, writes verification evidence |
| `git` | Creates feature branches and auto-commits around Spec Kit lifecycle events |
| `gym` | Provides optional operator-training gate commands |
| `bug` | Adds bug assessment, issue, fix, PR, and test workflow commands |
| `chore` | Adds maintenance chore workflow commands |
| `gh-triage` | Fetches and classifies GitHub issues, then delegates to bug, chore, or feature workflows |
| `spec-stats` | Generates spec dashboard and progress views |

The TDD extension manifest declares the four central commands: `speckit.tdd.setup`, `speckit.tdd.plan`, `speckit.tdd.run`, and `speckit.tdd.verify`. Its `before_implement` hook is deliberately non-optional in the manifest because the extension is designed to prevent implementation from writing behavior code before a failing test exists.

Sources: [tdd/extension.yml](.specify/extensions/tdd/extension.yml#L20-L54)

`.specify/memory/tdd-profile.md` records the verified Dart commands used by the TDD extension. It identifies `dart test` as the runner, records single-test, whole-file, full-suite, and coverage commands, and provides machine-readable YAML keys. This file is the bridge between generic agent tooling and the concrete Dart package.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L1-L29)

## Reading Progression
Use this repository map to choose the next page based on your immediate task. If you want the product overview, continue with [What This Monorepo Delivers and Why It Matters](1-what-this-monorepo-delivers-and-why-it-matters). If you want to run the code, go to [Quick Start: Your First Purchase-to-Entitlement Flow](2-quick-start-your-first-purchase-to-entitlement-flow). If you need local verification, read [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite). If you need to understand the package’s internal architecture, continue with [Architecture Overview: Port, Service, Adapters and the Clean-Architecture Strata](7-architecture-overview-port-service-adapters-and-the-clean-architecture-strata). If your task is spec or test evidence, continue with [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids) and [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes). If your task is release work, continue with [Release Workflow: Version Bump, Publish and Tag](27-release-workflow-version-bump-publish-and-tag). If your task is automated contribution, continue with [Fleet Agent Rules: Misfire Protocol, PR Pool and Dependency Locking](28-fleet-agent-rules-misfire-protocol-pr-pool-and-dependency-locking).