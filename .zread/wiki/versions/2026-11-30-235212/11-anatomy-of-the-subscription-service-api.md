`SubscriptionService` is the only class an application is expected to touch. It is a thin, pure-Dart coordinator that sits between a pluggable store adapter and your feature-gating code, exposing seven members: four commands that mutate store and entitlement state (`products`, `purchase`, `finishPurchase`, `restoreFor`) and three queries that read derived state (`entitlementsFor`, `hasEntitlement`, `snapshotFor`). Everything else in the package — the store port, the generated entities, the enums, the scriptable in-memory adapter — exists to serve this surface. This page dissects the shape of that surface: its constructor seams, its signatures, its return types, and the invariants each member guarantees. The semantic details behind those guarantees are documented separately, and cross-links are provided where the boundary is crossed.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L44), [spec.md](specs/001-subscription-port/spec.md#L144-L163)

## The Surface at a Glance

The service is deliberately narrow. Each member maps to exactly one functional requirement in the behavioral contract, which makes the API auditable: there is no method whose purpose is not pinned by a requirement identifier. The table below is the complete public surface, with the contract that governs each member.

| Member | Signature | Returns | Contract |
|---|---|---|---|
| `products` | `products(List<String> productIds)` | `Future<List<Product>>` | Catalog entries in request order, unknown ids omitted (FR-001) |
| `purchase` | `purchase(PurchaseRequest request)` | `Future<StorePurchase>` | Store outcome, corrected for placeholder ids; grants an entitlement (FR-002) |
| `finishPurchase` | `finishPurchase(StorePurchase purchase)` | `Future<void>` | Acknowledges by transaction id, idempotent (FR-003) |
| `restoreFor` | `restoreFor(String userId)` | `Future<List<StorePurchase>>` | Restored purchases, one entitlement re-granted each (FR-004) |
| `entitlementsFor` | `entitlementsFor(String userId, {Duration gracePeriod})` | `Future<List<Entitlement>>` | Stored entitlements with state re-derived against the clock (FR-005) |
| `hasEntitlement` | `hasEntitlement(String userId, String productId, {Duration gracePeriod})` | `Future<bool>` | True only for `active` or `gracePeriod` (FR-006, FR-007) |
| `snapshotFor` | `snapshotFor(String userId, {Duration gracePeriod})` | `Future<EntitlementSnapshot>` | id `snapshot-<userId>`, derived entitlements, clock stamp (FR-008) |

Two structural observations follow from this table. First, every member is `async` and returns a `Future`, even the ones that only read process-local memory — this keeps the surface uniform so a real store adapter with genuine I/O latency requires no signature change at the call site. Second, the grace window is a named optional parameter on all three read methods with a shared default of three days, so a caller that tunes the window tunes it consistently across gating, listing, and snapshotting rather than in one place only.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L43-L143), [spec.md](specs/001-subscription-port/spec.md#L83-L127)

```mermaid
classDiagram
    class SubscriptionService {
        +SubscriptionStorePort store
        +int Function() now
        -Map~String,Entitlement~ _entitlements
        +products(List~String~) Future~List~Product~~
        +purchase(PurchaseRequest) Future~StorePurchase~
        +finishPurchase(StorePurchase) Future~void~
        +restoreFor(String) Future~List~StorePurchase~~
        +entitlementsFor(String, Duration) Future~List~Entitlement~~
        +hasEntitlement(String, String, Duration) Future~bool~
        +snapshotFor(String, Duration) Future~EntitlementSnapshot~
        -_mapToEntitlement(StorePurchase, String) Entitlement
        -_deriveState(Entitlement, int, Duration) Entitlement
    }
    class SubscriptionStorePort {
        <<abstract>>
        +fetchProducts(List~String~)
        +purchase(PurchaseRequest)
        +restore()
        +finishPurchase(String)
    }
    class EntitlementSnapshotActive {
        <<extension>>
        +activeProductIds Set~String~
    }
    SubscriptionService --> SubscriptionStorePort : delegates commands
    SubscriptionService ..> EntitlementSnapshotActive : snapshot gates via
```

The two private members at the bottom of the class are the whole internal engine: `_mapToEntitlement` translates a store outcome into a domain entity once, at write time, and `_deriveState` recomputes a state at read time without mutating anything. The public API is therefore a pair of thin pipelines over those two functions, which is why the surface can stay this small.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L190)

## Construction: Two Injectable Seams

The constructor takes two optional dependencies and supplies a working default for each, so `SubscriptionService()` is a valid, fully functional instance with zero configuration — the form used in the package README and in the class's own doc example.

```dart
SubscriptionService({SubscriptionStorePort? store, int Function()? now})
  : store = store ?? InMemorySubscriptionStore(),
    now = now ?? (() => DateTime.now().millisecondsSinceEpoch);
```

The `store` seam is the platform boundary. Omitting it wires the scriptable in-memory adapter, which is why tests and the example app can construct a service without any platform channel; supplying it is how a StoreKit 2 or Play Billing adapter is introduced. The `now` seam is the clock boundary, expressed as a raw epoch-millisecond function rather than a `DateTime` supplier, matching the `int` timestamps carried by `StorePurchase` and `Entitlement`. Because the clock is read once per query (`final stamp = now();`) rather than per entitlement, a single `entitlementsFor` call evaluates every entitlement against one consistent instant — an entitlement cannot flip state mid-list.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L30-L38), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L33-L37), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L110-L124)

One consequence of the design deserves explicit statement because it surprises developers coming from a persistence-minded background: `_entitlements` is a private, in-process `Map<String, Entitlement>` keyed by entitlement id. Entitlements granted by `purchase` live only as long as the service instance does. There is no repository behind this map, and the generated CRUD stack elsewhere in the package is unrelated to it. Re-hydration across sessions is the job of `restoreFor`, which is why the store port exposes `restore()` at all.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L33-L34), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L84-L91)

## The Write Path

`products` is pure delegation — the service adds no filtering, sorting, or caching of its own, so the ordering and omission guarantees of FR-001 are actually enforced inside the adapter's `fetchProducts`. The service's contribution is that it is the single call site your UI needs, insulating callers from whether the catalog came from a store, a mock, or a fixture.

`purchase` is the most contract-dense member, and it does four distinct things in sequence. It awaits the store outcome; it repairs a placeholder product id by rebuilding the `StorePurchase` with the request's `productId` when the adapter returned an empty string; it maps the corrected outcome into an `Entitlement` attributed to `request.appAccountUserId`; and it stores that entitlement before returning the original store outcome to the caller. The return value is the `StorePurchase`, not the entitlement — the caller keeps the store object in order to finish it later, and reads entitlements back through the query methods.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L43-L74), [spec.md](specs/001-subscription-port/spec.md#L87-L95)

`finishPurchase` accepts the whole `StorePurchase` but forwards only `purchase.transactionId` to the port. That signature asymmetry is intentional: the service's public API deals in domain-shaped objects, while the port's contract is keyed by the store's own identifier. Idempotency is not implemented in the service — it is delegated entirely to the adapter, which the in-memory reference honors with a membership check on a `finished` list.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L76-L78), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L107-L109), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L77-L82)

`restoreFor` mirrors `purchase` but loops: it calls the port's no-argument `restore()`, maps each returned purchase with the caller-supplied `userId` (not with any attribution carried on the purchase), writes each entitlement into the map, and returns the restored purchases verbatim. Note the naming difference from the port — `restore()` versus `restoreFor(userId)` — which is the same domain-smoothing pattern seen in `finishPurchase`.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L82-L91)

## The Read Path

All three query members funnel through `entitlementsFor`, which is the single place where clock derivation happens. It samples the clock once, filters the entitlement map by `userId`, and maps each survivor through `_deriveState`, returning a non-growable list. Because `_deriveState` returns either the original object or a `copyWith` result, the stored entitlement is never mutated by a read — repeated queries at different simulated times yield different states from the same stored record.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L95-L107), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L173-L190)

`hasEntitlement` is a predicate over that list: it filters by `productId` and accepts only `active` or `gracePeriod`. This single boolean is the recommended gate for feature flags, and its correctness depends entirely on the derivation step upstream — a `revoked`, `expired`, or `pending` entitlement yields `false` without any special-casing in the predicate itself.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L109-L126)

`snapshotFor` wraps the same list in an `EntitlementSnapshot` whose id is `snapshot-<userId>` and whose `generatedAt` is a fresh clock sample. Because it reuses `entitlementsFor`, the snapshot and a subsequent `hasEntitlement` call cannot disagree unless the clock or the entitlement map changed between them.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L128-L143), [entitlement_snapshot.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement_snapshot/entitlement_snapshot.dart#L12-L17)

## The Canonical Lifecycle

The intended call order is purchase, optionally finish, then read. The example app implements exactly this sequence, and the diagram below shows how the service, the port, and the internal map interact across it.

```mermaid
sequenceDiagram
    participant App
    participant S as SubscriptionService
    participant P as SubscriptionStorePort
    App->>S: products([...ids])
    S->>P: fetchProducts(ids)
    P-->>S: List~Product~
    S-->>App: catalog
    App->>S: purchase(PurchaseRequest)
    S->>P: purchase(request)
    P-->>S: StorePurchase
    S->>S: _mapToEntitlement + store in map
    S-->>App: StorePurchase
    App->>S: finishPurchase(purchase)
    S->>P: finishPurchase(transactionId)
    App->>S: snapshotFor(userId)
    S->>S: entitlementsFor + _deriveState(now)
    S-->>App: EntitlementSnapshot
```

The example app's handlers make the ordering constraint concrete: `_purchase` refreshes the snapshot immediately after a successful purchase and shows "finish to grant", while `_finish` calls `finishPurchase` and then refreshes again. The service permits reading before finishing — the entitlement is granted at purchase time — but finishing is what stops the store from re-prompting.

Sources: [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L92-L150), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L48-L50)

## Error Propagation

The service declares no exceptions of its own and wraps nothing in `try`. A `SubscriptionException` raised by an adapter propagates to the caller unchanged, which means the typed taxonomy and its stable machine codes are a property of the port contract rather than of the service. The important behavioral guarantee is negative: because `_mapToEntitlement` is only reached after a successful `await`, a thrown error grants no entitlement at all — the map is untouched.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L51-L74), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L92), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L79-L95)

A returned outcome with `state: pending` is a different case and does grant an entitlement — one parked in `EntitlementState.pending`, which never gates. The distinction between "raised" and "returned" failure is the single most useful thing to internalize about this API, and it is examined in full in [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states).

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L167)

## The Snapshot Gate Extension

One extension ships alongside the class to keep call sites terse. `EntitlementSnapshotActive.activeProductIds` collapses a snapshot into a `Set<String>` of product ids whose entitlement is `active` or `gracePeriod`. Using a set literal gives deduplication for free, satisfying the "deduplicated" clause of FR-008, and it makes the common UI check a single expression: `snapshot.activeProductIds.contains('pro.monthly')`.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L207-L216), [spec.md](specs/001-subscription-port/spec.md#L123-L127)

## Composition Root and Public Exports

For applications that prefer dependency injection, the same file provides `registerSubscriptionDependencies(GetIt, {SubscriptionStorePort? store})`. It registers the port and the service as lazy singletons, resolving the service with the registered port so an injected adapter is honored; repeated resolution yields the identical instance. The service class itself is not otherwise coupled to `get_it` — the import exists solely for this function.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L237-L250)

The package barrel re-exports the service, the port, the in-memory store, both enums, and all four entities, so a single `import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';` is sufficient for the entire surface documented here. Note that `subscription_service.dart` also re-exports the store port directly, making the port available from either import path.

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L12-L12)

## Contract Invariants Worth Memorizing

| Invariant | Enforced by | Consequence for callers |
|---|---|---|
| Entitlement id is `ent-<transactionId>` | `_mapToEntitlement` | Deterministic ids; safe to key UI state on |
| Anonymous purchase falls back to transaction id as `userId` | `_mapToEntitlement` | Query with the transaction id when `appAccountUserId` was omitted |
| Empty product id from an adapter is replaced by the request's | `purchase` | `purchase.productId` is always the requested id |
| Reads never mutate stored state | `_deriveState` returns copies | Safe to re-query at arbitrary clock values |
| Revoked is never re-derived | `_deriveState` early return | A revoked entitlement stays revoked forever |
| Null `expiresAt` is never clock-derived | `_deriveState` early return | Consumables and pending states keep their stored state |
| Raised errors grant nothing | `await` precedes mapping | No cleanup needed after a failed purchase |

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L55-L71), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L163-L189)

## Where to Go Next

Having established the shape of the surface, the natural progression is to open the two internal functions that give it meaning. [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states) expands the `PurchaseState` → `EntitlementState` table and the placeholder-id repair, while [Clock Derivation: Active, Grace Window, Expiry and the Revoked Invariant](13-clock-derivation-active-grace-window-expiry-and-the-revoked-invariant) walks the boundary conditions of `_deriveState`. For the write-path semantics in depth — attribution, restoration, and why finishing is idempotent — continue to [Attribution, Restoration and Idempotent Finishing](14-attribution-restoration-and-idempotent-finishing), and for consuming `snapshotFor` in UI and telemetry, see [Snapshots and Feature Gating for UI and Telemetry](15-snapshots-and-feature-gating-for-ui-and-telemetry). If the goal is to implement the port this service delegates to, [The Store Port Contract: Products, Purchase, Restore, Finish](8-the-store-port-contract-products-purchase-restore-finish) is the prerequisite read, followed by [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling).