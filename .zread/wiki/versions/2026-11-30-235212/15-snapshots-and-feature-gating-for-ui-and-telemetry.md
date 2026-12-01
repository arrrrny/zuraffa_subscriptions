A subscription package earns its keep at the moment a screen decides what to show and an analytics pipeline decides what to record. In `zuraffa_subscriptions` that moment is served by a single immutable value — the **EntitlementSnapshot** — produced by `SubscriptionService.snapshotFor(userId)`. The snapshot is a point-in-time projection of a user's entitlements, each already re-derived against the injectable clock, and it is the one object the documentation explicitly designates "for gate checks and UI" and "for UI/telemetry." This page explains how that snapshot is assembled, how the `activeProductIds` extension and `hasEntitlement` turn it into a feature gate, and how its serializable shape makes it a ready telemetry payload. It assumes you already understand entitlement state derivation, which is covered in [Clock Derivation: Active, Grace Window, Expiry and the Revoked Invariant](13-clock-derivation-active-grace-window-expiry-and-the-revoked-invariant).

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L14-L25), [spec.md](specs/001-subscription-port/spec.md#L20-L31)

## The Snapshot as a Derived, Immutable Projection

The central design decision is that a snapshot is never a raw copy of stored state — it is a **derived projection**. `snapshotFor` does not read the entitlement map directly; it calls `entitlementsFor`, which walks every entitlement for the user and runs `_deriveState` against the current clock stamp and the grace window before collecting the results. The snapshot therefore freezes a fully-resolved view: an entitlement that expired two seconds ago reads `expired` inside the snapshot even though its stored state may still say `active`. Because the whole pipeline is anchored to the injected `now` function, the same code path is deterministic in tests and honest in production.

The diagram below traces the data flow from a store outcome to the two consumers of the snapshot — the UI gate and the telemetry sink. The branch point that matters is `_deriveState`: it is the only place where the passage of time (or the inviolable `revoked` state) changes what a gate will see.

```mermaid
flowchart TD
    A["Store outcome<br/>purchase / restore"] --> B["_mapToEntitlement<br/>PurchaseState → EntitlementState"]
    B --> C["_entitlements map<br/>keyed by entitlement id"]
    C --> D["entitlementsFor(userId, gracePeriod)"]
    D --> E["_deriveState(entitlement, now(), gracePeriod)"]
    E --> F["EntitlementSnapshot<br/>id, userId, entitlements, generatedAt"]
    F --> G["activeProductIds (extension)"]
    F --> H["hasEntitlement(userId, productId)"]
    F --> I["toJson / toJsonLean"]
    G --> J["UI feature gating"]
    H --> J
    I --> K["Telemetry / analytics payload"]
```

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L95-L143), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L173-L190)

## Anatomy of the EntitlementSnapshot

The snapshot is a Zorphy-generated entity with four fields, and its minimalism is deliberate: everything a gate or a telemetry record needs and nothing it does not. The `entitlements` list is fully materialized (not lazy), so a consumer can iterate it, serialize it, or reduce it to a set without further async work.

| Field | Type | Meaning | Source of value |
|-------|------|---------|-----------------|
| `id` | `String` | Stable snapshot identity, `snapshot-<userId>` | Constructed in `snapshotFor` |
| `userId` | `String` | Attribution the snapshot belongs to | Passed to `snapshotFor` |
| `entitlements` | `List<Entitlement>` | The user's clock-derived entitlements | `entitlementsFor` output |
| `generatedAt` | `int` | Epoch-millisecond capture time | The injectable `now()` clock |

The `id` convention `snapshot-<userId>` and the `generatedAt` clock stamp are not cosmetic — they are pinned by the behavioral contract (FR-008) so that a snapshot is self-identifying and self-timestamping. The generated `.zorphy.dart` part supplies `copyWith`, field-based `==`/`hashCode`, and a `patchWith` mutator, all of which treat the snapshot as an immutable value that is replaced rather than mutated.

Sources: [entitlement_snapshot.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement_snapshot/entitlement_snapshot.dart#L10-L17), [entitlement_snapshot.zorphy.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement_snapshot/entitlement_snapshot.zorphy.dart#L31-L43), [spec.md](specs/001-subscription-port/spec.md#L123-L127)

## Building the Snapshot: `snapshotFor` Mechanics

`snapshotFor` is a thin, readable composition of three concerns. It first resolves the derived entitlements through `entitlementsFor` (passing the caller's optional `gracePeriod`, defaulting to three days), then stamps `generatedAt` from `now()`, then wraps everything with the `snapshot-<userId>` id. There is no hidden state and no side effect — the snapshot is a pure function of the entitlement map, the user id, the clock, and the grace window at the instant of the call.

```dart
Future<EntitlementSnapshot> snapshotFor(
  String userId, {
  Duration gracePeriod = const Duration(days: 3),
}) async {
  final entitlements = await entitlementsFor(userId, gracePeriod: gracePeriod);
  return EntitlementSnapshot(
    id: 'snapshot-$userId',
    userId: userId,
    entitlements: entitlements,
    generatedAt: now(),
  );
}
```

Because `entitlementsFor` re-derives each state, the snapshot already reflects grace and expiry transitions. The unit behavior U8 pins this end to end: with a fixed clock, one active-forever product and one product sitting inside its grace window, the resulting snapshot reports `generatedAt` equal to the clock, contains both an `active` and a `gracePeriod` entitlement, and reduces to the deduplicated set of both product ids.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L128-L143), [u8_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u8_subject.dart#L30-L77)

## Feature Gating: `activeProductIds` and `hasEntitlement`

Feature gating in this package is intentionally binary and centralized on one rule: **only `active` and `gracePeriod` states unlock a feature.** That rule is expressed twice, over the same snapshot data, so a UI that renders many gates and a call site that checks one gate can never disagree. The `EntitlementSnapshotActive` extension reduces the snapshot's entitlements to a `Set<String>` of product ids whose derived state is `active` or `gracePeriod` — a set, so duplicates from multiple transactions for the same product collapse to one id. The `hasEntitlement` method answers the single-product question by reusing `entitlementsFor` and applying the identical predicate.

The table below is the complete gating contract. It follows directly from the `activeProductIds` predicate and the `hasEntitlement` condition, and it is the surface a feature flag ultimately depends on.

| EntitlementState | Gates a feature? | Rationale |
|------------------|------------------|-----------|
| `active` | Yes | Within the paid window (`stamp < expiresAt`) |
| `gracePeriod` | Yes | Inside the grace window after expiry; billing recovery still honored |
| `expired` | No | Past `expiresAt + gracePeriod` |
| `revoked` | No | Preserved verbatim; refunds must never keep features unlocked |
| `pending` | No | Never gates and is never clock-activated (null expiry stands) |
| `billingRetry` | No | Reserved enum value with no producing path in v1 |

```dart
// Single-product gate
final hasPro = await subs.hasEntitlement(userId, 'pro.monthly');

// Many-product gate for a screen
final snapshot = await subs.snapshotFor(userId);
final canUsePro = snapshot.activeProductIds.contains('pro.monthly');
```

The revoked exclusion is the security-critical row: FR-006 requires that a `revoked` entitlement be preserved verbatim by derivation and excluded from both `hasEntitlement` and `activeProductIds`, so a refund or chargeback closes the gate immediately rather than waiting for the clock. The `pending` exclusion (FR-007) ensures an unconfirmed transaction never prematurely unlocks anything.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L109-L126), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L207-L216), [spec.md](specs/001-subscription-port/spec.md#L111-L122)

## The Snapshot as a Telemetry Payload

The word "telemetry" in this package is a role, not a subsystem: the package does not emit analytics itself, it produces a **serializable, timestamped, self-identifying record** that a telemetry layer can forward. Three properties make the snapshot fit that role. First, `generatedAt` is an epoch-millisecond capture time drawn from the same injectable clock, so every record carries an authoritative timestamp. Second, the generated `.g.dart` part provides `toJson`/`fromJson` that round-trip every field, including the nested `Entitlement` list, so the snapshot serializes cleanly for transport. Third, the `.zorphy.dart` part exposes `toJsonLean`, which walks the JSON and strips any `__typename` keys — a convenience for GraphQL-shaped pipelines that must not carry type metadata.

```dart
final snapshot = await subs.snapshotFor(userId);
final record = snapshot.toJson();      // full round-trippable map
final lean   = snapshot.toJsonLean();  // __typename stripped
// forward `record` (id, userId, generatedAt, entitlements) to analytics
```

The behavioral contract ties this together: User Story 1 states that "the snapshot carries the derived entitlements for UI and telemetry," and the README advertises `snapshotFor(userId)` with the inline comment `// for UI/telemetry`. The snapshot is thus the single object that serves both the gate and the log, which is precisely why its states are derived before capture rather than after.

Sources: [entitlement_snapshot.g.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement_snapshot/entitlement_snapshot.g.dart#L9-L32), [entitlement_snapshot.zorphy.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement_snapshot/entitlement_snapshot.zorphy.dart#L168-L185), [spec.md](specs/001-subscription-port/spec.md#L20-L31)

## Snapshots in the Example UI

The Flutter example makes the snapshot's dual purpose tangible in a single card. `_refreshSnapshot` calls `snapshotFor(_demoUser)` and stores the result, and the Entitlements card renders the snapshot `id`, the `generatedAt` stamp, one row per entitlement showing its derived state, and a `FutureBuilder` per product that surfaces `hasEntitlement`. This is the canonical pattern an intermediate developer should copy: fetch the snapshot once, drive list-style UI from `snapshot.entitlements`, and drive per-feature toggles from either `activeProductIds` or `hasEntitlement`.

```dart
Text('snapshot: ${_snapshot?.id ?? '-'} · '
    'generated ${_snapshot?.generatedAt ?? 0}'),
for (final entitlement in _snapshot?.entitlements ?? const [])
  ListTile(
    title: Text(entitlement.productId),
    subtitle: Text('${entitlement.state.name} · granted ${entitlement.grantedAt}'),
  ),
```

The shipped test suite pins the same behavior at the service level: the "gate checks + snapshot" group asserts that `hasEntitlement` follows derivation and that `snapshotFor` carries the derived entitlements, the clock stamp, and the correct `activeProductIds` set.

Sources: [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L102-L109), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L269-L302), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L187-L235)

## Contract Summary

The snapshot-and-gating surface is governed by three requirements that a reviewer can check mechanically. FR-008 fixes the snapshot's id, contents, and clock stamp and pins `activeProductIds` to exactly the `active`/`gracePeriod` product ids (deduplicated). FR-005 governs the derivation that runs before capture. FR-006 governs the revoked exclusion that keeps refunds honest. Behavior U8 is the automated proof for FR-008, and the traceability matrix records that mapping.

| Requirement | Guarantee | Pinned by |
|-------------|-----------|-----------|
| FR-008 | `snapshotFor` returns `snapshot-<userId>`, derived entitlements, clock `generatedAt`; `activeProductIds` = deduplicated active/grace ids | U8 (automated) |
| FR-005 | Derivation before capture: active → gracePeriod → expired against the injectable clock | U5 / U8 |
| FR-006 | `revoked` preserved verbatim and excluded from gates and `activeProductIds` | U6 |

Sources: [spec.md](specs/001-subscription-port/spec.md#L104-L127), [traceability.md](specs/001-subscription-port/tdd/traceability.md#L31), [test-list.md](specs/001-subscription-port/tdd/test-list.md#L33)

## Where to Go Next

To understand the state values that flow into every snapshot, read [Domain Model: Product, Purchase, Entitlement, Snapshot and the State Enums](9-domain-model-product-purchase-entitlement-snapshot-and-the-state-enums). For the full derivation rules that run before capture, continue to [Clock Derivation: Active, Grace Window, Expiry and the Revoked Invariant](13-clock-derivation-active-grace-window-expiry-and-the-revoked-invariant). To see how the snapshot's serializability is generated and where the DO-NOT-EDIT boundaries lie, read [Generated Code Boundaries: Zorphy Entities, JSON Parts and DO-NOT-EDIT Zones](10-generated-code-boundaries-zorphy-entities-json-parts-and-do-not-edit-zones). Finally, for the typed failures that a gate must handle when a store call raises instead of returning, proceed to [Typed Error Taxonomy and Stable Machine Codes](16-typed-error-taxonomy-and-stable-machine-codes).