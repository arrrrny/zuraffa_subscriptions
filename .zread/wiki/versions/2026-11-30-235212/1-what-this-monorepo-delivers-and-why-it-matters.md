This page is the entry point to the repository documentation. It explains **what the project produces**, **which problems it solves**, and **what a beginner should read next**, without diving into installation commands or implementation details. The scope is deliberately limited to orientation: by the end, you should understand both the value of the package and the boundary between what ships in this repository and what remains a future platform adapter.

Sources: [README.md](README.md#L1-L6), [PUBLISH.md](PUBLISH.md#L7-L12)

## What the Project Actually Delivers

The repository delivers **typed in-app purchases and subscriptions for the Zuraffa ecosystem**. Its central design is a **store port** behind a **service**: the port defines the operations needed to communicate with a store, while the service turns store transactions into domain entitlements that an application can use for access decisions. Instead of making application code interpret purchase transactions directly, the package gives it a consistent entitlement model.

Sources: [README.md](README.md#L3-L6), [zuraffa_subscriptions README](packages/zuraffa_subscriptions/README.md#L22-L29)

Although the repository is called a monorepo, it currently contains **one publishable package**: `packages/zuraffa_subscriptions`. The publish configuration explicitly describes it as a single pure-Dart package. StoreKit 2 and Play Billing adapters are **future federated siblings**, expected to occupy paths such as `packages/zuraffa_subscriptions_<platform>`; they are not included here.

Sources: [PUBLISH.md](PUBLISH.md#L7-L12), [root README](README.md#L8-L18)

The app-facing API can be understood as a small set of questions:

| Operation | Question it answers | Why it matters to a beginner |
| --- | --- | --- |
| `products(productIds)` | Which requested products exist in the store catalog? | Provides the catalog data needed before a purchase. |
| `purchase(PurchaseRequest)` | Can this user start the purchase? | Produces a store purchase and its corresponding domain entitlement. |
| `finishPurchase(purchase)` | Has the store transaction been acknowledged? | Completes the store-side lifecycle after validation or processing. |
| `restoreFor(userId)` | What purchases can be recovered for this user? | Re-grants entitlements from restored store purchases. |
| `hasEntitlement(userId, productId)` | Does the user currently have access? | Gates functionality on active or grace-period state. |
| `snapshotFor(userId)` | What is the user’s complete entitlement state? | Supplies derived state for UI and telemetry. |

Sources: [SubscriptionStorePort](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L109), [SubscriptionService](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L42-L143)

The default `InMemorySubscriptionStore` is important for a first encounter with the project. It is a **fully scriptable, pure-Dart store** with a catalog, scriptable next purchase outcomes, owned purchases, and a finish log. This makes the purchase-to-entitlement flow demonstrable without requiring a real billing environment. A real platform adapter can later replace that default while implementing the same port.

Sources: [InMemorySubscriptionStore](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L5-L18), [service constructor](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38)

## The Core Value: Transactions Become Honest Access State

A store transaction and an entitlement are not the same thing. A purchase may be **purchased**, **pending**, **expired**, or **revoked**; only some of those outcomes should unlock a feature. The package’s reason to exist is this translation: purchased and restored outcomes become active entitlements, while pending, expired, and revoked outcomes remain non-gating states. Clock derivation can subsequently move an entitlement through active, grace-period, and expired states, but it preserves revoked state verbatim.

Sources: [package README](packages/zuraffa_subscriptions/README.md#L24-L29), [specification scenarios](specs/001-subscription-port/spec.md#L20-L59)

This distinction matters because it prevents common but costly mistakes. A pending purchase must not unlock premium functionality, an expired subscription must not remain active forever, and a revoked transaction must not regain access through expiry calculations. Typed store failures also grant nothing. The result is a model in which **access is derived from an explicit entitlement state**, rather than inferred from the mere existence of a transaction.

Sources: [package README](packages/zuraffa_subscriptions/README.md#L26-L29), [state derivation](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L190)

## Architecture at a Glance

Read the following diagram from left to right. Solid arrows show the current dependency path from application code to the service and its store contract. Dashed arrows represent future sibling adapters, not code currently shipped in this repository.

```mermaid
flowchart LR
    UI["Your application and UI"] --> SVC["SubscriptionService"]
    SVC --> PORT["SubscriptionStorePort"]
    PORT --> MEM["InMemorySubscriptionStore<br/>default and test seam"]
    PORT -.->|future sibling| SK["StoreKit 2 adapter"]
    PORT -.->|future sibling| PB["Play Billing adapter"]
    SVC --> ENT["Derived entitlements and snapshots"]
    ENT --> UI
```

Sources: [root README](README.md#L3-L15), [public exports](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

The architectural key is the **dependency boundary**. The service depends on `SubscriptionStorePort`, not on a particular billing SDK. Its constructor uses `InMemorySubscriptionStore` when no store is supplied, but it also accepts an injected store. That is the seam through which a real adapter can be introduced without changing the application-facing entitlement flow.

Sources: [SubscriptionService constructor](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38), [InMemorySubscriptionStore declaration](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L5-L6)

## Repository Shape

The repository separates the shipped implementation, behavioral contract, example application, and release tooling:

```text
.
├── packages/
│   └── zuraffa_subscriptions/       # the publishable Dart package
│       ├── lib/                     # public API and implementation
│       ├── test/                    # automated tests
│       └── example/                 # Flutter demonstration app
├── specs/
│   └── 001-subscription-port/       # approved behavioral contract
├── scripts/                         # publication and repository helpers
├── AGENTS.md                        # repository contribution rules
├── PUBLISH.md                       # publication configuration
├── CHANGELOG.md                     # repository-level release history
└── mutation-test.xml                # mutation-testing evidence
```

Sources: [root README](README.md#L8-L22), [PUBLISH.md](PUBLISH.md#L7-L34)

For a beginner, the most useful distinction is between `packages/zuraffa_subscriptions/lib`, which contains the reusable package, and `packages/zuraffa_subscriptions/example`, which contains a Flutter application demonstrating it. The example is described as working on **Android, iOS, and macOS**, and its full-flow widget test exercises catalog, purchase, finish, entitlement, and restore behavior.

Sources: [example README](packages/zuraffa_subscriptions/example/README.md#L3-L18), [example test description](packages/zuraffa_subscriptions/example/README.md#L27-L28)

The repository also keeps contribution rules alongside the code. One notable rule is that shared package behavior is fixed **at the package level**, once, rather than patched separately in each consumer. This explains why the repository is organized around a reusable package and its ecosystem release, rather than around a single application.

Sources: [AGENTS.md](AGENTS.md#L117-L123)

## Quality Evidence Included in the Repository

The project is more than executable example code: it includes a **behavioral contract and quality evidence**. The approved specification records user scenarios, acceptance examples, and numbered functional requirements. The package documentation states that the contract is driven through the `zfa tdd` cycle, with receipts and a cycle log retained under the specification directory.

Sources: [specification header](specs/001-subscription-port/spec.md#L1-L16), [package README](packages/zuraffa_subscriptions/README.md#L31-L34)

| Artifact | Role |
| --- | --- |
| `specs/001-subscription-port/spec.md` | Pins the expected behavior and requirement identifiers. |
| `packages/zuraffa_subscriptions/test/` | Contains the executable verification suite. |
| `specs/001-subscription-port/tdd/` | Holds the documented red-green development evidence. |
| `mutation-test.xml` | Records mutation-testing evidence without being part of the published package. |
| Example widget test | Drives the complete demonstration flow as executable documentation. |

Sources: [specification requirements](specs/001-subscription-port/spec.md#L79-L83), [PUBLISH.md](PUBLISH.md#L29-L34), [example README](packages/zuraffa_subscriptions/example/README.md#L27-L28)

The package changelog records twelve pinned behaviors with a green test engine and a **rating-A mutation audit** over the production surface. For a new contributor, these artifacts provide a way to understand not only what the code does, but also how the project verifies that its tests are meaningful.

Sources: [package changelog](packages/zuraffa_subscriptions/CHANGELOG.md#L75-L77), [package changelog](packages/zuraffa_subscriptions/CHANGELOG.md#L109-L111)

## Choose Your Reading Path

| Your goal | Recommended pages |
| --- | --- |
| See the first complete purchase-to-entitlement flow | [Quick Start: Your First Purchase-to-Entitlement Flow](2-quick-start-your-first-purchase-to-entitlement-flow) |
| Understand the package, specifications, scripts, and tooling | [Repo Layout: Package, Specs, Scripts and Agent Tooling](3-repo-layout-package-specs-scripts-and-agent-tooling) |
| Learn the architectural layers and contracts | [Architecture Overview: Port, Service, Adapters and the Clean-Architecture Strata](7-architecture-overview-port-service-adapters-and-the-clean-architecture-strata) |
| Run and verify the project locally | [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite), [Running the Flutter Example App on Android, iOS and macOS](5-running-the-flutter-example-app-on-android-ios-and-macos) |
| Build or understand a real store adapter | [The Store Port Contract: Products, Purchase, Restore, Finish](8-the-store-port-contract-products-purchase-restore-finish), [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling) |
| Contribute through the specification and TDD process | [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids), [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes) |

The most direct first pass is to read [Quick Start: Your First Purchase-to-Entitlement Flow](2-quick-start-your-first-purchase-to-entitlement-flow), then [Repo Layout: Package, Specs, Scripts and Agent Tooling](3-repo-layout-package-specs-scripts-and-agent-tooling), and finally [Architecture Overview: Port, Service, Adapters and the Clean-Architecture Strata](7-architecture-overview-port-service-adapters-and-the-clean-architecture-strata). That sequence moves from **observable behavior**, to **repository organization**, to **design rationale**, which is the least demanding route for a beginner.