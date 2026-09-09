# Feature Specification: subscription-port — the typed in-app purchase & entitlement suite

**Feature Branch**: `001-subscription-port`

**Created**: 2026-09-09

**Status**: Approved (brownfield: the service shipped with `65c0e3f` carrying a
partial suite; this feature brings the remaining behavioral surface fully under
the zfa TDD discipline)

**Template Version**: `zuraffa-1.0`

**Input**: User description: "In-app purchases and subscriptions for the
Zuraffa ecosystem — SubscriptionStorePort (products / purchase / restore /
finishPurchase) behind a SubscriptionService that maps store transactions into
domain entitlements and re-derives state against the clock."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - A developer gates a feature on entitlement state (Priority: P1)

An app developer attributes a purchase to the signed-in user's account id,
finishes the store transaction, and gates a premium feature with
`hasEntitlement(userId, productId)`. The purchase maps into a domain
entitlement owned by that user, the derived state is honest against the clock
(active while subscribed, gracePeriod inside the configurable grace window,
expired past it), and the snapshot carries the derived entitlements for UI and
telemetry. A store outcome that is not an entitlement (a cancellation, a
typed pending, a revoked transaction) never grants access.

**Why this priority**: gating on entitlements is the package's reason to
exist; every other behavior feeds this loop.

**Acceptance Scenarios**:

1. **Given** a scripted purchased outcome and an attributed request, **When** the app calls `purchase` and finishes the transaction, **Then** the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only.
   **Type**: acceptance
2. **Given** the same flow without an `appAccountUserId` (manual: unit behavior U2), **When** the app calls `purchase`, **Then** the entitlement falls back to the transaction id as its owner.
3. **Given** an entitlement with `expiresAt` in the past but inside the grace window (manual: unit behaviors U5 and U8), **When** the snapshot is taken, **Then** the entitlement reads `gracePeriod`; past the window `expired`; `hasEntitlement` true only inside the window.

### User Story 2 - A developer reacts to store lifecycle outcomes (Priority: P1)

A store adapter reports lifecycle outcomes that are not plain purchases: a
purchase waiting on parental approval (`pending`), a subscription the store
already reports as lapsed at restore time (`expired`), and a transaction the
store revoked (refunds, chargebacks). The service maps each into its honest
domain state — `pending` stays pending and never gates, `expired` reads
expired immediately, and `revoked` is preserved verbatim by clock derivation
(a revoked entitlement is never re-activated by expiry math) — and excludes
all three from `hasEntitlement` and the snapshot's active product ids.

**Why this priority**: without the revoked/lapsed mappings the entitlement
model lies about access; refunds would keep premium features unlocked.

**Acceptance Scenarios**:

1. **Given** a store outcome with `state: pending` (manual: unit behavior U7), **When** it is purchased, **Then** the entitlement state is `pending` and `hasEntitlement` is false regardless of the clock.
2. **Given** a store outcome with `state: expired` (manual: unit behavior U4), **When** it is restored, **Then** the entitlement state is `expired`, not `pending`.
3. **Given** a store outcome with `state: revoked` (manual: unit behavior U6), **When** it is purchased or restored, **Then** the entitlement state is `revoked`, clock derivation preserves it verbatim, and it is excluded from `hasEntitlement` and `activeProductIds`.

### User Story 3 - A developer scripts the store for tests (Priority: P2)

A test author uses the in-memory default store as a scriptable fake: the
catalog answers which products exist, the next purchase outcome is scriptable
exactly once (purchase/error), owned purchases accumulate for restore, and
the finish log stays idempotent. The typed error taxonomy
(cancelled / product_unavailable / store_unavailable / pending) travels
unchanged from the store port through the service.

**Why this priority**: the in-memory store is the package's test seam and the
reference contract every real adapter must honor.

**Acceptance Scenarios**:

1. **Given** a purchase for a product id outside the catalog (manual: unit behavior U11), **When** the purchase is attempted, **Then** the typed `product_unavailable` error is raised and no entitlement is granted.
2. **Given** a scripted error outcome (manual: unit behavior U11), **When** two purchases run, **Then** the first raises the scripted error and the second resolves with the default outcome.
3. **Given** several owned purchases (manual: unit behaviors U3 and U11), **When** restore runs twice, **Then** both restores return the same unmodifiable list and finishing a transaction twice logs it once.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: `SubscriptionService.products` MUST return the store catalog
  entries for the requested ids, preserving request order and omitting unknown
  ids. *(Already pinned by the shipped suite — out of this feature's additive
  scope.)*
- **FR-002**: `SubscriptionService.purchase` MUST map a successful store
  outcome into a domain entitlement granted immediately:
  `purchased`/`restored` outcomes map to `EntitlementState.active`; the
  entitlement id is `ent-<transactionId>`; and the entitlement's `userId` MUST
  be the request's `appAccountUserId` when present, falling back to the
  transaction id for anonymous purchases (the README's
  purchase→`hasEntitlement(userId, …)` flow MUST hold). An adapter returning a
  placeholder product id (empty string) MUST be corrected to the request's
  productId.
- **FR-003**: `SubscriptionService.finishPurchase` MUST acknowledge via the
  store port by transaction id and MUST be idempotent (a transaction already
  finished is not finished again).
- **FR-004**: `SubscriptionService.restoreFor(userId)` MUST return the store's
  restored purchases and (re)grant one entitlement per restored purchase
  attributed to the passed `userId`; a restored outcome the store already
  reports as `expired` MUST map to `EntitlementState.expired`, never
  `pending`.
- **FR-005**: Entitlement state derivation against the injectable clock MUST
  be: before `expiresAt` → `active` (unless `revoked`, which is preserved
  verbatim); at or after `expiresAt` but strictly before
  `expiresAt + gracePeriod` → `gracePeriod`; at or after
  `expiresAt + gracePeriod` → `expired`; and an entitlement with a null
  `expiresAt` MUST never be clock-derived (its stored state stands). The
  default grace window is 3 days and callers MAY pass a custom one.
- **FR-006**: The `PurchaseState` enum MUST gain a `revoked` value and a store
  outcome with `state: revoked` MUST map to `EntitlementState.revoked`; a
  revoked entitlement MUST be preserved verbatim by state derivation (no
  active/grace/expired re-derivation) and MUST be excluded from
  `hasEntitlement` and from the snapshot's `activeProductIds`.
- **FR-007**: Store failures MUST surface as the typed
  `SubscriptionException` taxonomy (`cancelled`, `product_unavailable`,
  `store_unavailable`, `pending`) with stable machine codes; a raised typed
  error MUST grant no entitlement; and a successfully returned store outcome
  with `state: pending` MUST map to `EntitlementState.pending` which never
  gates (`hasEntitlement` false) and is never clock-activated (null expiry
  stands).
- **FR-008**: `SubscriptionService.snapshotFor(userId)` MUST return a snapshot
  with id `snapshot-<userId>`, the user's derived entitlements, and
  `generatedAt` stamped from the injectable clock; the `activeProductIds`
  extension MUST be exactly the product ids whose entitlement derives to
  `active` or `gracePeriod` (deduplicated).
- **FR-009**: The generated entities (`Product`, `Purchase`, `Entitlement`,
  `EntitlementSnapshot`) MUST round-trip `toJson` → `fromJson` preserving
  every field; `copyWith` MUST replace only the given fields; equality MUST be
  field-based.
- **FR-010**: The composition root `registerSubscriptionDependencies` MUST
  register the store port and `SubscriptionService` as lazy singletons on the
  provided `GetIt` — repeated resolution yields identical instances, and an
  injected store is honored. *(Already pinned by the shipped suite — out of
  this feature's additive scope.)*
- **FR-011**: The `InMemorySubscriptionStore` default MUST honor: catalog
  gating (a purchase for an id outside the catalog raises
  `product_unavailable`), exactly-once outcome scripting (a scripted
  purchase/error outcome is consumed by one purchase call, then the default
  outcome stands), restore returning an unmodifiable view of the accumulated
  owned purchases, and an idempotent finish log.

## API Surface Contracts

**Domain**:
- `SubscriptionService`: `products(List<String>) -> List<Product>`, `purchase(PurchaseRequest) -> StorePurchase`, `finishPurchase(StorePurchase) -> Future<void>`, `restoreFor(String) -> List<StorePurchase>`, `entitlementsFor(String) -> List<Entitlement>`, `hasEntitlement(String, String) -> bool`, `snapshotFor(String) -> EntitlementSnapshot`
- `SubscriptionException`: `code() -> String`
- `Entities`: `roundTrip() -> bool`
- `CompositionRoot`: `registerSubscriptionDependencies(GetIt) -> Future<void>`

**Data**:
- `InMemorySubscriptionStore`: `fetchProducts(List<String>) -> List<Product>`, `purchase(PurchaseRequest) -> StorePurchase`, `restore() -> List<StorePurchase>`, `finishPurchase(String) -> void`

## API Surface Contracts

- **Domain**: `SubscriptionService`, `SubscriptionStorePort`,
  `SubscriptionException`, entities (`Product`, `Purchase`, `Entitlement`,
  `EntitlementSnapshot`), enums (`PurchaseState`, `EntitlementState`) — pure
  Dart, no Flutter.
- **Data**: `InMemorySubscriptionStore` — the scriptable default port
  implementation; real StoreKit 2 / Play Billing adapters are federated
  siblings outside this package.

## Key Entities *(include if feature involves data)*

- **Entitlement**: `id` (`ent-<transactionId>`), `userId` (attribution),
  `productId`, `state` (`EntitlementState`), `grantedAt`, `expiresAt?`.
- **StorePurchase**: store-side outcome — `transactionId`, `productId`,
  `state` (`PurchaseState`), `purchasedAt`, `expiresAt?`, `pendingFinish`,
  `receipt?`.
- **EntitlementSnapshot**: `id` (`snapshot-<userId>`), `userId`,
  `entitlements`, `generatedAt`.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-1**: Every FR above is pinned by at least one behavior in the TDD plan,
  driven red→green through the `zfa tdd` cycle with receipts in
  `specs/001-subscription-port/tdd/`.
- **SC-2**: `dart test` is green on the full suite (shipped 12 + additive
  gap suite) after the cycle.
- **SC-3**: The README's advertised purchase→gate flow passes as written.

## Assumptions

- Store adapters are the plug-in seam; their platform transports
  (StoreKit 2, Play Billing) live in federated sibling packages.
- `EntitlementState.billingRetry` stays reserved (no producing path in v1) —
  flagged for a future spec when a store adapter reports billing retry states.
- Clock math is epoch milliseconds; the clock is injectable for tests.
