# Test List: 001-subscription-port

## Outer loop: acceptance behaviors

One per acceptance criterion in `spec.md`.

| id | behavior | traces | state |
| -- | -------- | ------ | ----- |
| A1 | the granted entitlement is owned by the app account and `hasEntitlement` is true for that user only. | AC-1 | PENDING |

## Outer loop: widget behaviors

UI acceptance scenarios (bug #830): asserted through a testWidgets pair — a view-builder subject stub plus a widget test that pumps the view and asserts the scenario.

The `kind` cell is the finder-kind taxonomy (issue #1140): the scenario verbs' predicted assertion classes — presence, absence, route-outcome, enabled-state, sequence — or `none` when no finder is derivable. `zfa tdd gen` selects the assertion template by it and refuses a row whose kind column drifted from the scenario prose; verify-red's kind gate (issue #959/#964) certifies on the same vocabulary.

| id | behavior | kind | traces | state |
| -- | -------- | ---- | ------ | ----- |

## Inner loop: unit behaviors

One per functional requirement in `spec.md`.

| id | behavior | traces | state |
| -- | -------- | ------ | ----- |
| U1 | `SubscriptionService.products` MUST return the store catalog | FR-001 | PENDING |
| U2 | `SubscriptionService.purchase` MUST map a successful store | FR-002 | PENDING |
| U3 | `SubscriptionService.finishPurchase` MUST acknowledge via the | FR-003 | PENDING |
| U4 | `SubscriptionService.restoreFor(userId)` MUST return the store's | FR-004 | PENDING |
| U5 | Entitlement state derivation against the injectable clock MUST | FR-005 | PENDING |
| U6 | The `PurchaseState` enum MUST gain a `revoked` value and a store | FR-006 | PENDING |
| U7 | Store failures MUST surface as the typed | FR-007 | PENDING |
| U8 | `SubscriptionService.snapshotFor(userId)` MUST return a snapshot | FR-008 | PENDING |
| U9 | The generated entities (`Product`, `Purchase`, `Entitlement`, | FR-009 | PENDING |
| U10 | The composition root `registerSubscriptionDependencies` MUST | FR-010 | PENDING |
| U11 | The `InMemorySubscriptionStore` default MUST honor: catalog | FR-011 | PENDING |

## Key entities

| entity | fields |
| ------ | ------ |
| Entitlement |  |

## Routing provenance

Per-behavior routing decisions (issue #951): what each decision consulted — a declared marker/contract row, or the labeled legacy fallback to migrate.

route: A1 -> acceptance lane [fallback: legacy description classifier matched — add `**Type**: acceptance` to the scenario]
route: U1 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U2 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U3 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U4 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U5 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U6 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U7 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U8 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U9 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U10 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]
route: U11 -> unit lane [fallback: legacy description classifier matched — trace FR to a declared contract row]

