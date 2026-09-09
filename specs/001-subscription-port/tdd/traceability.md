# Traceability: 001-subscription-port

Coverage proof for `zfa tdd plan` (bug #846): every FR/AC requirement statement maps to a behavior row or an explicit manual declaration. Verify re-checks the hash — a spec edited after plan is drift (exit 3, re-plan required).

<!-- tdd:traceability
spec-hash: sha256:55e932439e610588a7b43d8889440e2a92f363b8cfa57ae7ef947e35d507aaf5
statements: 20
automated: 12
manual: 8
open-gaps: 0
-->

| requirement | line | statement | behavior | status |
| --- | --- | --- | --- | --- |
| AC-1 | 36 | 1. **Given** a scripted purchased outcome and an attributed request, **When** the app calls `purchase` and finishes the transaction, **Then** the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only. | A1 | automated |
| AC-2 | 37 | 2. **Given** the same flow without an `appAccountUserId` (manual: unit behavior U2), **When** the app calls `purchase`, **Then** the entitlement falls back to the transaction id as its owner. | — | manual (owner: unit behavior U2) |
| AC-3 | 38 | 3. **Given** an entitlement with `expiresAt` in the past but inside the grace window (manual: unit behaviors U5 and U8), **When** the snapshot is taken, **Then** the entitlement reads `gracePeriod`; past the window `expired`; `hasEntitlement` true only inside the window. | — | manual (owner: unit behaviors U5 and U8) |
| AC-4 | 56 | 1. **Given** a store outcome with `state: pending` (manual: unit behavior U7), **When** it is purchased, **Then** the entitlement state is `pending` and `hasEntitlement` is false regardless of the clock. | — | manual (owner: unit behavior U7) |
| AC-5 | 57 | 2. **Given** a store outcome with `state: expired` (manual: unit behavior U4), **When** it is restored, **Then** the entitlement state is `expired`, not `pending`. | — | manual (owner: unit behavior U4) |
| AC-6 | 58 | 3. **Given** a store outcome with `state: revoked` (manual: unit behavior U6), **When** it is purchased or restored, **Then** the entitlement state is `revoked`, clock derivation preserves it verbatim, and it is excluded from `hasEntitlement` and `activeProductIds`. | — | manual (owner: unit behavior U6) |
| AC-7 | 74 | 1. **Given** a purchase for a product id outside the catalog (manual: unit behavior U11), **When** the purchase is attempted, **Then** the typed `product_unavailable` error is raised and no entitlement is granted. | — | manual (owner: unit behavior U11) |
| AC-8 | 75 | 2. **Given** a scripted error outcome (manual: unit behavior U11), **When** two purchases run, **Then** the first raises the scripted error and the second resolves with the default outcome. | — | manual (owner: unit behavior U11) |
| AC-9 | 76 | 3. **Given** several owned purchases (manual: unit behaviors U3 and U11), **When** restore runs twice, **Then** both restores return the same unmodifiable list and finishing a transaction twice logs it once. | — | manual (owner: unit behaviors U3 and U11) |
| FR-001 | 82 | - **FR-001**: `SubscriptionService.products` MUST return the store catalog | U1 | automated |
| FR-002 | 86 | - **FR-002**: `SubscriptionService.purchase` MUST map a successful store | U2 | automated |
| FR-003 | 95 | - **FR-003**: `SubscriptionService.finishPurchase` MUST acknowledge via the | U3 | automated |
| FR-004 | 98 | - **FR-004**: `SubscriptionService.restoreFor(userId)` MUST return the store's | U4 | automated |
| FR-005 | 103 | - **FR-005**: Entitlement state derivation against the injectable clock MUST | U5 | automated |
| FR-006 | 110 | - **FR-006**: The `PurchaseState` enum MUST gain a `revoked` value and a store | U6 | automated |
| FR-007 | 115 | - **FR-007**: Store failures MUST surface as the typed | U7 | automated |
| FR-008 | 122 | - **FR-008**: `SubscriptionService.snapshotFor(userId)` MUST return a snapshot | U8 | automated |
| FR-009 | 127 | - **FR-009**: The generated entities (`Product`, `Purchase`, `Entitlement`, | U9 | automated |
| FR-010 | 131 | - **FR-010**: The composition root `registerSubscriptionDependencies` MUST | U10 | automated |
| FR-011 | 136 | - **FR-011**: The `InMemorySubscriptionStore` default MUST honor: catalog | U11 | automated |

