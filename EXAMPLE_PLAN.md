---
schema_version: 1
repo: arrrrny/zuraffa_subscriptions
layout: multi-package
primary_package: zuraffa_subscriptions@8.0.0-dev.66
generated_from_commit: c3af3d4
existing_example_status: partial
packages:
  - name: zuraffa_subscriptions
    path: packages/zuraffa_subscriptions
    kind: dart
    example_dir: packages/zuraffa_subscriptions/example
    entrypoint: packages/zuraffa_subscriptions/example/lib/main.dart
total_requirements: 6
---

# Example Plan — zuraffa_subscriptions

## 1. Package Mission, Ecosystem Role & Repo Rules

- **Mission**: Typed in-app purchases and subscriptions for the Zuraffa ecosystem, offering a scriptable `SubscriptionStorePort` behind `SubscriptionService` that maps store transactions into derived entitlement snapshots.
- **Ecosystem role**: Pure-Dart multi-package workspace (`zuraffa_subscriptions_workspace`, private root at `.`, single publishable member `packages/zuraffa_subscriptions@8.0.0-dev.66`, Dart SDK `^3.13.0`). Depends on `zuraffa_core`, `zorphy`, and `zorphy_annotation`; consumed upstream by `zuraffa_purchase` (acyclic dependency graph — `zuraffa_subscriptions` depends on no purchase package).
- **Package & barrel inventory**:
  - `zuraffa_subscriptions` (`packages/zuraffa_subscriptions`) — barrel: `lib/zuraffa_subscriptions.dart` (38 total symbols: 14 primary symbols + 24 Zorphy companions across 4 parents: `Entitlement`, `EntitlementSnapshot`, `Product`, `Purchase`).
  - CLI executables: none (`executables: []`, `bin_files: []`).
- **Mandatory repo rules** (from `AGENTS.md`, `README.md`, and `~/.agents/AGENTS.md`):
  - Zorphy/zfa CLI generation rule: `Entitlement`, `EntitlementSnapshot`, `Product`, and `Purchase` are Zorphy v3 archetypes with `*.zorphy.dart` parts — never hand-write `$Entity` or hand-edit `*.zorphy.dart`.
  - Pure-Dart contract boundary: `packages/zuraffa_subscriptions` stays Flutter-free so `zuraffa_purchase` and pure-Dart tests can consume it directly.
  - Behavioral spec contract: `specs/001-subscription-port` defines the contract driven through `zfa tdd`.
  - Test concurrency cap: `flutter test --concurrency=2` and `dart test -j 2`.
  - Misfire & PR rules: stop on first misfire, report to `arrrrny/zuraffa` or `arrrrny/zuraffa_subscriptions`, work in `/tmp` clones, and let the forklift pool own PR merges.
  - Spelling rule: GitHub owner is `arrrrny` (exactly four `r`s).

## 2. Current Example Audit & Pub.dev Compliance Gap

`packages/zuraffa_subscriptions/example/` already hosts a clean, pub.dev-discoverable 2-file Flutter demo (`lib/main.dart`, `test/widget_test.dart`, 422 lines) using `publish_to: none`, `path: ../`, and `package:material_ui/material_ui.dart` (not deprecated `material.dart`).
- **Already covered** (8 / 14 primary symbols): `InMemorySubscriptionStore`, `EntitlementSnapshot`, `Product`, `PurchaseRequest`, `StorePurchase`, `SubscriptionException`, `SubscriptionService`, `SubscriptionsModule`.
- **Missing** (6 / 14 primary symbols): `Entitlement`, `EntitlementState`, `PurchaseState`, `Purchase`, `SubscriptionStorePort`, `EntitlementSnapshotActive` — plus zero explicit verification of Zorphy companion surfaces (`copyWith`, JSON/wire round-trip, `Patch`, `MockData`, `Lenses`/`Fields`) for the 4 parent archetypes (24 companion symbols).
- **Manifest drift**: `packages/zuraffa_subscriptions/example/pubspec.yaml` declares `zuraffa_core: ^8.0.0-dev.51` (behind `8.0.0-dev.66`) and `environment.sdk: ^3.13.2` while the package declares `^3.13.0`. Root `example/` contains only a stub `README.md` (0 Dart files).

| Check | Current State | Required Target | Gap? |
| ----- | ------------- | --------------- | ---- |
| Example directory location | Present at `packages/zuraffa_subscriptions/example/` (2 Dart files, 422 lines); root `example/` is stub README only | Pub.dev-discoverable `packages/zuraffa_subscriptions/example/` | No |
| `example/pubspec.yaml` | Present (`publish_to: none`, `zuraffa_subscriptions: path: ../`), `zuraffa_core: ^8.0.0-dev.51` | `publish_to: none` + `path: ../` + aligned `zuraffa_core` constraint | **Yes (Version Drift)** |
| `example/README.md` | Present (34 lines, maps core operations to UI panels, lacks assertion/coverage accounting for the 6 missing symbols) | Full feature × surface × assertion table covering all 14 primary symbols + Zorphy companions | **Yes** |
| Entrypoint (`lib/main.dart`) | Present (exercises catalog → purchase → finish → restore → entitlements + `SubscriptionException` banner) | Self-verifying runnable demo + coverage of all 14 primary symbols | **Yes (Partial)** |
| Headless verification test (Flutter/plugins) | Present (`test/widget_test.dart` drives main flow) | Add `test/example_verification_test.dart` asserting all 14 primary symbols + 24 companions | **Yes (Partial)** |
| Primary API coverage | **8 / 14** primary symbols covered; **6 / 14** uncovered | 100% (14 / 14 primary + 24 Zorphy companions) | **Yes** |

### Publishable Package Audit Table

| Publishable Package | Path | Example Dir | Current Dart Files | Barrels | How Exercised in Plan |
| ------------------- | ---- | ----------- | ------------------ | ------- | --------------------- |
| `zuraffa_subscriptions` | `packages/zuraffa_subscriptions` | `packages/zuraffa_subscriptions/example` | 2 (422 lines) | `zuraffa_subscriptions.dart` | Existing Flutter demo + extended `example_verification_test.dart` (`REQ-01..REQ-06`) |

## 3. Execution & Verification Harness

Exact commands `package-example-build` must run to bootstrap, analyze, format, and verify the example offline and deterministically:

```bash
cd packages/zuraffa_subscriptions/example
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test --concurrency=2 test/widget_test.dart test/example_verification_test.dart
```

- **Exit-code & output contract**: Prints `[PASS] REQ-XX: <title>` for each requirement, `[WORKAROUND arrrrny/<repo>#N]` or `[BLOCKED arrrrny/<repo>#N]` if an issue was filed, and ends with `ALL CHECKS PASSED` (exit 0). Any unexpected assertion failure exits non-zero.
- **Offline determinism strategy**:
  - Uses `InMemorySubscriptionStore` seeded with a deterministic demo catalog (`pro-monthly`, `pro-yearly`) and `setNextError(...)` for scripted store failures.
  - Custom `SubscriptionStorePort` fake exercised inline for contract verification with zero live StoreKit/Play Billing accounts or network calls.

## 4. Exhaustive Requirements Matrix

| ID | Package / Barrel | Feature Area | Public Surface | Core Assertions | Status |
| -- | ---------------- | ------------ | -------------- | --------------- | ------ |
| REQ-01 | `zuraffa_subscriptions` / `zuraffa_subscriptions.dart` | Catalog loading, `Product` archetype & store port seam | `Product`, `InMemorySubscriptionStore`, `SubscriptionStorePort` (+ `Product` companions) | Unknown IDs absent; `Product` wire round-trip, patch, mock & equality | PENDING |
| REQ-02 | `zuraffa_subscriptions` / `zuraffa_subscriptions.dart` | Purchase lifecycle, `Purchase` archetype & `PurchaseState` | `PurchaseRequest`, `StorePurchase`, `Purchase`, `PurchaseState` (+ `Purchase` companions) | Pending → purchased/finished/restored transitions across every `PurchaseState` | PENDING |
| REQ-03 | `zuraffa_subscriptions` / `zuraffa_subscriptions.dart` | Entitlement derivation, `EntitlementState` & snapshot extension | `Entitlement`, `EntitlementState`, `EntitlementSnapshot`, `EntitlementSnapshotActive` (+ companions) | Every `EntitlementState` handled; `EntitlementSnapshotActive` accurately reports active entitlements | PENDING |
| REQ-04 | `zuraffa_subscriptions` / `zuraffa_subscriptions.dart` | `SubscriptionService` full end-to-end flow | `SubscriptionService` | Catalog → purchase → finish → entitlements → restore matches `widget_test.dart` + edge cases | PENDING |
| REQ-05 | `zuraffa_subscriptions` / `zuraffa_subscriptions.dart` | `SubscriptionsModule` lifecycle & custom port injection | `SubscriptionsModule` | Start/stop lifecycle with injected `SubscriptionStorePort` (no service locator) | PENDING |
| REQ-06 | `zuraffa_subscriptions` / `zuraffa_subscriptions.dart` | Typed `SubscriptionException` & error banner audit | `SubscriptionException` | `setNextError` surfaces verbatim in banner and never leaks raw exceptions | PENDING |

### REQ-01: Catalog Loading, `Product` Archetype & `SubscriptionStorePort` Seam

- **Package & Barrel(s)**: `zuraffa_subscriptions` — `package:zuraffa_subscriptions/zuraffa_subscriptions.dart`
- **Target Example File(s)**: `packages/zuraffa_subscriptions/example/lib/main.dart`, `packages/zuraffa_subscriptions/example/test/example_verification_test.dart`
- **Public Surface Covered**: `Product`, `InMemorySubscriptionStore`, `SubscriptionStorePort` (plus Zorphy companions rolled up under `Product`)
- **Scenario to Implement**: Seed `InMemorySubscriptionStore` (typed as `SubscriptionStorePort`) with `Product.fromTrusted(...)` items, query `products(['pro-monthly', 'missing.product'])`, and exercise `Product` wire round-trip, `copyWith`, generated `Patch`, `MockData`, and `Lenses`/`Fields`.
- **Assertions Required**:
  - `'pro-monthly'` is returned with exact `storeId`, `priceMicros`, `currency`, and `period`; `'missing.product'` is omitted (not synthesized or throwing).
  - `Product` JSON/wire round-trip satisfies value equality.
  - Implementing a custom `SubscriptionStorePort` wrapper compiles cleanly against pure Dart.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Empty `productIds` query must return an empty list without throwing.
  - Negative `priceMicros` or empty IDs must be rejected by `Product` validation (vs `fromTrusted`).

### REQ-02: Purchase Lifecycle, `Purchase` Archetype & `PurchaseState` Enum

- **Package & Barrel(s)**: `zuraffa_subscriptions` — `package:zuraffa_subscriptions/zuraffa_subscriptions.dart`
- **Target Example File(s)**: `packages/zuraffa_subscriptions/example/test/example_verification_test.dart`
- **Public Surface Covered**: `PurchaseRequest`, `StorePurchase`, `Purchase`, `PurchaseState` (plus Zorphy companions rolled up under `Purchase`)
- **Scenario to Implement**: Execute a `PurchaseRequest` against the store, inspect the returned `StorePurchase` and typed `Purchase`, exhaustively switch over every `PurchaseState` value, call `finishPurchase`, and round-trip `Purchase` through JSON/wire, `copyWith`, and `Patch`.
- **Assertions Required**:
  - Every `PurchaseState` enum value is exercised/asserted without default wildcard omission.
  - `Purchase` preserves `appAccountUserId`, `productId`, and transaction timestamps across wire round-trip.
  - Finishing a purchase transitions its state deterministically.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Double-calling `finishPurchase` on an already-finished transaction must be idempotent or return a clear typed failure.
  - Nullable `Purchase` timestamps cleared via `copyWith`/patch must not silently retain stale values.

### REQ-03: Entitlement Derivation, `EntitlementState` & `EntitlementSnapshotActive`

- **Package & Barrel(s)**: `zuraffa_subscriptions` — `package:zuraffa_subscriptions/zuraffa_subscriptions.dart`
- **Target Example File(s)**: `packages/zuraffa_subscriptions/example/test/example_verification_test.dart`
- **Public Surface Covered**: `Entitlement`, `EntitlementState`, `EntitlementSnapshot`, `EntitlementSnapshotActive` (plus Zorphy companions rolled up under `Entitlement` and `EntitlementSnapshot`)
- **Scenario to Implement**: Inspect derived `Entitlement` records and `EntitlementSnapshot` before purchase, while pending, after finish, and across every `EntitlementState` value; call every helper exposed by `EntitlementSnapshotActive`; round-trip both Zorphy archetypes through JSON/wire, `copyWith`, and `Patch`.
- **Assertions Required**:
  - `EntitlementSnapshotActive` reports `false` before finish / when expired/revoked, and `true` when active.
  - Every `EntitlementState` value is handled explicitly in the verification suite.
  - Both `Entitlement` and `EntitlementSnapshot` pass wire round-trip equality and companion checks.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Verify `EntitlementSnapshotActive` is explicitly imported and tested (currently uncovered in `widget_test.dart` and `lib/main.dart`).
  - Boundary check: an entitlement expiring exactly at `now` should behave deterministically (active vs expired per spec).

### REQ-04: `SubscriptionService` Full End-to-End Flow

- **Package & Barrel(s)**: `zuraffa_subscriptions` — `package:zuraffa_subscriptions/zuraffa_subscriptions.dart`
- **Target Example File(s)**: `packages/zuraffa_subscriptions/example/lib/main.dart`, `packages/zuraffa_subscriptions/example/test/widget_test.dart`, `packages/zuraffa_subscriptions/example/test/example_verification_test.dart`
- **Public Surface Covered**: `SubscriptionService`
- **Scenario to Implement**: Run the existing `widget_test.dart` flow (`products` → `purchase` → `finishPurchase` → `entitlementsFor` / `hasEntitlement` / `snapshotFor` → `restoreFor`) and extend verification to cover user isolation (user A's entitlement is never visible to user B).
- **Assertions Required**:
  - Existing `widget_test.dart` passes under `flutter test --concurrency=2`.
  - Unfinished purchase does not silently masquerade as finished; finishing makes `hasEntitlement` and `snapshotFor` reflect active access.
  - `restoreFor('other-user')` never leaks `'demo-user'`'s entitlements.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Calling `restoreFor` with no prior purchases must return empty cleanly without throwing.

### REQ-05: `SubscriptionsModule` Lifecycle & Custom Port Injection

- **Package & Barrel(s)**: `zuraffa_subscriptions` — `package:zuraffa_subscriptions/zuraffa_subscriptions.dart`
- **Target Example File(s)**: `packages/zuraffa_subscriptions/example/lib/main.dart`, `packages/zuraffa_subscriptions/example/test/example_verification_test.dart`
- **Public Surface Covered**: `SubscriptionsModule`
- **Scenario to Implement**: Construct `SubscriptionsModule(store: ...)` with both `InMemorySubscriptionStore` and a custom delegating `SubscriptionStorePort`; run `start(ZfaContext.root())`, exercise `module.service`, call `stop()`, and restart cleanly.
- **Assertions Required**:
  - `SubscriptionsModule.start` exposes a non-null configured `service`.
  - `stop()` is idempotent and releases state cleanly.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Align `zuraffa_core: ^8.0.0-dev.51` in `packages/zuraffa_subscriptions/example/pubspec.yaml` with the current workspace line (`8.0.0-dev.66`) during maintenance.

### REQ-06: Typed `SubscriptionException` Error Propagation

- **Package & Barrel(s)**: `zuraffa_subscriptions` — `package:zuraffa_subscriptions/zuraffa_subscriptions.dart`
- **Target Example File(s)**: `packages/zuraffa_subscriptions/example/lib/main.dart`, `packages/zuraffa_subscriptions/example/test/example_verification_test.dart`
- **Public Surface Covered**: `SubscriptionException`
- **Scenario to Implement**: Configure `InMemorySubscriptionStore.setNextError(SubscriptionException(...))` and trigger catalog, purchase, finish, and restore failures; verify both programmatic error handling and verbatim UI error-banner rendering in the example app.
- **Assertions Required**:
  - `setNextError` throws the exact typed `SubscriptionException` once and clears afterward so the retry succeeds.
  - UI error banner displays the exception details verbatim without crashing the widget tree.
- **Battle-Test Probes (Likely Real Gaps)**:
  - Ensure `SubscriptionException` preserves code/message fields across `toString()` and UI formatting.

## 5. Public API Coverage Accounting

| Package | Barrel | Total Symbols | Primary Symbols | Zorphy Companions (Parents) | Covered by REQs | Unaccounted |
| ------- | ------ | ------------- | --------------- | --------------------------- | --------------- | ----------- |
| `zuraffa_subscriptions` | `zuraffa_subscriptions.dart` | `38` | `14` | `24` (`4`: `Entitlement`, `EntitlementSnapshot`, `Product`, `Purchase`) | `REQ-01..REQ-06` | `0` |

## 6. Gap & Workaround Log

Appended in real time by `package-example-build` whenever a real package or ecosystem misfire is discovered and filed via `/oracle-create-issue`.

| Req ID | Owning Repo | Misfire Summary | Issue (`/oracle-create-issue`) | Workaround / Status |
| ------ | ----------- | --------------- | ------------------------------ | ------------------- |
