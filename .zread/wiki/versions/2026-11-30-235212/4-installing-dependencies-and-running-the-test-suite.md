You are reading **Installing Dependencies and Running the Test Suite** — the fourth stop in *Get Started*, positioned right after you have seen [what the monorepo delivers](1-what-this-monorepo-delivers-and-why-it-matters) and [how the repo is laid out](3-repo-layout-package-specs-scripts-and-agent-tooling). This page has one job: take a clean checkout of `zuraffa_subscriptions` and get its **test suite green on your machine**. It covers the Dart SDK you need, how dependencies resolve, what the fifteen test files actually check, and the exact commands to run one test, one file, or the whole suite. It deliberately stops short of running the Flutter example app and of regenerating code — those are the next two pages.

Sources: [README.md](README.md#L1-L23), [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L1-L16)

## What You Need Before You Start

The package under `packages/zuraffa_subscriptions` is a **pure Dart package**, not a Flutter module, so the only hard requirement is a Dart SDK new enough for its language version. The bundled example app is a separate Flutter project with a slightly higher SDK floor; you do not need it to run the package tests. The table below is the complete prerequisite set, and nothing else is required to reach a green suite.

| Requirement | Version | Needed for |
| --- | --- | --- |
| Dart SDK | `^3.11.0` | The `zuraffa_subscriptions` package and its tests |
| Flutter SDK | `^3.13.2` (Dart) | Only the `example/` app — see the next page |
| Network access | — | First `dart pub get` resolves from pub.dev |

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L9-L16), [pubspec.yaml](packages/zuraffa_subscriptions/example/pubspec.yaml#L6-L14)

## The End-to-End Flow

Installing and verifying is a short, repeatable loop: resolve dependencies once, then run the suite as often as you like. The diagram below is the whole journey; the sections that follow expand each node. The one decision point that matters is the very first one — if `dart pub get` fails to resolve, the cause is almost always the SDK version or the pinned `xml` override, both of which are covered in the troubleshooting table.

```mermaid
flowchart TD
    A[Install Dart SDK ^3.11.0] --> B[cd packages/zuraffa_subscriptions]
    B --> C[dart pub get]
    C --> D{Resolved cleanly?}
    D -->|No| E[Check SDK version and xml 7.1.0 override]
    E --> C
    D -->|Yes| F[dart analyze]
    F --> G[dart test]
    G --> H{All green?}
    H -->|Yes| I[Ready to code]
    H -->|No| J[Read the failure output and cycle log]
    J --> K[Troubleshooting table]
    K --> G
```

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L14-L29), [dart_test.yaml](packages/zuraffa_subscriptions/dart_test.yaml#L1-L25)

## Step 1 — Install Dependencies

Change into the package directory and run `dart pub get`. This reads `pubspec.yaml`, resolves the four runtime dependencies (`get_it`, `json_annotation`, `zorphy_annotation`, and the `zuraffa` core) plus the five dev dependencies (`build_runner`, `json_serializable`, `lints`, `mutation_test`, `test`), and writes a local `pubspec.lock`. Note that the repository's `.gitignore` excludes `pubspec.lock`, so a fresh clone has **no lockfile** — the resolver builds one for you on this first run, and it stays untracked.

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L12-L23), [.gitignore](.gitignore#L1-L12)

```sh
cd packages/zuraffa_subscriptions
dart pub get
```

One line in `pubspec.yaml` is load-bearing and easy to overlook: a `dependency_overrides` block pins `xml` to `7.1.0`. This is a fleet-wide policy that keeps graphs which still transitively pull the abandoned `minio` (which wants `xml` 6.x) resolving cleanly. If you ever see a version-solving failure mentioning `xml` or `minio`, confirm this override is still present before anything else.

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L35-L38)

## Step 2 — Confirm the Toolchain

Before running tests, a quick static check confirms the analyzer is wired and the sources compile. The Dart TDD profile records `dart analyze` as the static-analysis step for this stack. It is optional but cheap, and it surfaces missing generated parts early — the package ships its generated `*.g.dart` and `*.zorphy.dart` files committed under `lib/`, so a clean checkout analyzes without a regeneration step.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L5-L12), [product.g.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/product/product.g.dart#L1-L1)

```sh
dart analyze
```

## The Test Suite at a Glance

The suite is fifteen files, and understanding how they are grouped turns a wall of output into a readable map. There are **four lanes**: a day-zero smoke test that proves the runner itself is wired, one behavioral test that exercises the full purchase-to-entitlement journey, one mock-certification contract that pins the generated data source, and the spec-driven TDD lane (one acceptance test plus eleven unit tests, one per functional requirement). The visual below is the actual `test/` tree; the table after it names what each lane proves.

```
packages/zuraffa_subscriptions/test/
├── bootstrap_smoke_test.dart
├── subscription_test.dart
├── mock/
│   └── entitlement/
│       ├── entitlement_mock_contract_test.dart
│       └── mock-cert.Entitlement.json
└── tdd/
    └── 001-subscription-port/
        ├── a1_test.dart
        ├── u1_test.dart … u11_test.dart
        └── subjects/  (a1_subject.dart, u1_subject.dart … u11_subject.dart)
```

Sources: [bootstrap_smoke_test.dart](packages/zuraffa_subscriptions/test/bootstrap_smoke_test.dart#L1-L16), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L1-L29)

| Lane | File(s) | What it proves |
| --- | --- | --- |
| Smoke | `test/bootstrap_smoke_test.dart` | `package:test` resolves and the baseline is green on day zero |
| Behavioral | `test/subscription_test.dart` | Catalog, purchase→entitlement, idempotent finish, restore, clock derivation, snapshots, typed errors |
| Mock contract | `test/mock/entitlement/entitlement_mock_contract_test.dart` | The generated mock satisfies the `EntitlementDataSource` interface |
| Acceptance (outer loop) | `test/tdd/001-subscription-port/a1_test.dart` | AC-1: the granted entitlement is owned by the app account |
| Unit (inner loop) | `test/tdd/001-subscription-port/u1…u11_test.dart` | One behavior per functional requirement FR-001…FR-011 |

Sources: [test-list.md](specs/001-subscription-port/tdd/test-list.md#L1-L36), [entitlement_mock_contract_test.dart](packages/zuraffa_subscriptions/test/mock/entitlement/entitlement_mock_contract_test.dart#L1-L22)

The TDD tests are **generated** and carry a header that names the behavior id, the source criterion, and the assertion kind, so a failure message tells you exactly which requirement broke. Each unit test drives a small stub under `subjects/` and asserts the real outcome once implemented, which is why a red unit test is an *assertion* failure rather than a thrown error.

Sources: [u1_test.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/u1_test.dart#L1-L42)

## Step 3 — Run the Tests

From the package directory, `dart test` runs the entire suite. The Dart TDD profile defines four canonical invocations, and they are the only commands you need to memorize. Prefer the narrowest one that answers your question: a single `--plain-name` run while you iterate, a whole file when you finish one, and the bare `dart test` as the final gate.

| Goal | Command |
| --- | --- |
| One test by name | `dart test {file} --plain-name "{name}"` |
| One whole file | `dart test {file}` |
| Full suite | `dart test` |
| Coverage | `dart test --coverage` |

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L14-L29)

```sh
# the whole suite
dart test

# a single behavior by its plain name
dart test test/tdd/001-subscription-port/u1_test.dart \
  --plain-name "U1 — \`SubscriptionService.products\` MUST return the store catalog"
```

Behavior is configured entirely by `dart_test.yaml`, which is generated by `zfa setup`. The knobs below are the ones that change what you see and how fast it runs. The most important is the **tier system**: the `slow` tag is excluded by default, so the ordinary `dart test` run is the fast lane, and the `integration` preset (which gates the ffi golden fixture lane) is opt-in via `--preset=integration`.

| Key | Value | Effect |
| --- | --- | --- |
| `color` | `true` | Colored output |
| `concurrency` | `4` | Parallel test threads |
| `timeout` | `30s` | Per-test timeout |
| `retry` | `0` | No automatic retries |
| `tags` | `slow`, `integration` | Declared tiers (so tagged tests never warn) |
| `exclude_tags` | `slow` | Default run skips the slow tier |
| `presets.integration` | `include_tags: integration` | `dart test --preset=integration` runs the golden lane |

Sources: [dart_test.yaml](packages/zuraffa_subscriptions/dart_test.yaml#L1-L25)

There is one fleet guard worth knowing even locally: **cap test concurrency at 2** with `dart test -j 2`. This repository's `dart_test.yaml` sets `concurrency: 4`, but the fleet rule lowers it on any host that also runs the forklift pool, because a single un-capped fan once starved the shared host. Pass `-j 2` when you are on a shared machine, and never raise it there.

Sources: [AGENTS.md](AGENTS.md#L153-L173), [dart_test.yaml](packages/zuraffa_subscriptions/dart_test.yaml#L4-L8)

## Step 4 — Coverage (Optional)

When you want a coverage number rather than a pass/fail, run the suite with `--coverage` and then format the raw output with the `coverage` package. This is the same two-command sequence the TDD profile records, and it is the evidence trail behind the traceability artifacts.

Sources: [tdd-profile.md](.specify/memory/tdd-profile.md#L11-L12)

```sh
dart test --coverage
dart run coverage:format_coverage
```

## Reading the Results

A green run prints `All tests passed!`; a red run prints the failing test's name, the expected-versus-actual mismatch, and a one-line "To run this test again" hint you can paste verbatim. Because this is a spec-driven repo, a red **acceptance** test is not automatically a bug — the outer-loop `a1` test is the driver that turns green as the behavior lands, and its red→green transitions are recorded in the cycle log. The baseline artifact captures exactly this: a `dart test` run whose only failure is the acceptance test, which is the expected mid-cycle state.

Sources: [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L1-L46), [run-baseline.json](specs/001-subscription-port/tdd/run-baseline.json#L1-L1)

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| `dart: command not found` | Dart SDK missing or too old | Install Dart `^3.11.0` |
| Version solving fails on `xml`/`minio` | Missing override | Keep `dependency_overrides: xml: 7.1.0` |
| Missing `.g.dart` / `.zorphy.dart` | Generated parts absent | They are committed; if truly missing, see [Code Generation with build_runner and the Zorphy Builder](6-code-generation-with-build_runner-and-the-zorphy-builder) |
| A `slow`/`integration` test never runs | Default excludes `slow` | `dart test --preset=integration` |
| Host load spikes during a run | Concurrency 4 | `dart test -j 2` |
| A unit test fails | Real regression or mid-cycle red | Read the output; the cycle log shows the intended red→green |

Sources: [dart_test.yaml](packages/zuraffa_subscriptions/dart_test.yaml#L10-L24), [AGENTS.md](AGENTS.md#L20-L37)

## Where to Go Next

With the suite green, the natural next step is to see the same flow running as a real app, then to understand how the generated code the tests depend on is produced. After that, the deep-dive lane explains *why* the suite is shaped this way — the red-green cycle, the traceability and coverage proof, and the mutation audit that grades test quality.

- Next: [Running the Flutter Example App on Android, iOS and macOS](5-running-the-flutter-example-app-on-android-ios-and-macos)
- Then: [Code Generation with build_runner and the Zorphy Builder](6-code-generation-with-build_runner-and-the-zorphy-builder)
- Related deep dives: [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes), [Traceability, Test List and Coverage Proof](24-traceability-test-list-and-coverage-proof), [Mutation Testing and the Test Quality Audit](25-mutation-testing-and-the-test-quality-audit)