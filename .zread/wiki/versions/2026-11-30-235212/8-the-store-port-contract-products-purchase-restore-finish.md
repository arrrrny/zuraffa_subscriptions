`SubscriptionStorePort` is the only seam between this package and the platform billing world. It is a four-method abstract interface, expressed in pure Dart, that names exactly what a store adapter must be able to do — list products, run a purchase, replay history, and acknowledge a transaction — and nothing more. Everything the service knows about "the store" arrives through this contract as one of three shapes: a `Product` list, a `StorePurchase` outcome, or a typed `SubscriptionException`. This page dissects that contract operation by operation, defines the two data carriers that cross it, and states the invariants an adapter must honor for the service's entitlement semantics to hold.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L110), [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L1-L18)

## The Four Operations

The port is deliberately minimal: four async methods, each with one job. The diagram below shows the canonical call order the service and the example app both use — catalog first, then purchase, then finish, with restore as the recovery path that replays what the store already knows.

```mermaid
sequenceDiagram
    participant App
    participant Svc as SubscriptionService
    participant Port as SubscriptionStorePort
    App->>Svc: products([ids])
    Svc->>Port: fetchProducts(ids)
    Port-->>Svc: List<Product> (unknown ids absent)
    App->>Svc: purchase(PurchaseRequest)
    Svc->>Port: purchase(request)
    Port-->>Svc: StorePurchase (or throws SubscriptionException)
    App->>Svc: finishPurchase(storePurchase)
    Svc->>Port: finishPurchase(transactionId)
    App->>Svc: restoreFor(userId)
    Svc->>Port: restore()
    Port-->>Svc: List<StorePurchase>
```

| Operation | Signature | Contract obligation |
|---|---|---|
| Products | `fetchProducts(List<String> productIds) → Future<List<Product>>` | Return catalog entries for the requested ids; unknown ids are simply absent, not an error |
| Purchase | `purchase(PurchaseRequest) → Future<StorePurchase>` | Launch the store flow and resolve the store-side outcome; failures raise typed errors |
| Restore | `restore() → Future<List<StorePurchase>>` | Return the current user's prior purchases so entitlements can be re-granted |
| Finish | `finishPurchase(String transactionId) → Future<void>` | Acknowledge the transaction so the store stops reminding; must be idempotent |

Note the shape of the finish operation: the port takes a bare `transactionId`, while the service's public `finishPurchase` takes the whole `StorePurchase` and unwraps the id on the way through. That asymmetry keeps the port keyed on the store's own identity for a transaction rather than on a domain object.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L95-L109), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L76-L78)

## PurchaseRequest: What the Caller Supplies

A purchase crosses the port in one direction only, wrapped in `PurchaseRequest`. It carries the store product id — not the domain product id — plus two optional fields that exist for real platform adapters: `oldPurchaseId` for Android replacement modes (upgrade/downgrade), and `appAccountUserId` for fraud checks and receipt attribution. The in-memory reference adapter reads only `productId`; the other two are declared for adapters that need them, which is why they are nullable and defaulted.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L4-L20)

## StorePurchase: What the Adapter Returns

`StorePurchase` is the store's verdict, and it is the single most consequential type in the contract because the service maps it directly into a domain entitlement. Every field is a store fact, expressed in epoch milliseconds rather than `DateTime`, so the value can travel over a platform channel without conversion ambiguity.

| Field | Type | Meaning at the boundary |
|---|---|---|
| `transactionId` | `String` | The store's unique transaction identity; becomes the entitlement id suffix and the finish key |
| `productId` | `String` | The product purchased; an empty string is treated as a placeholder and corrected from the request |
| `state` | `PurchaseState` | The outcome vocabulary the service maps into entitlement states |
| `purchasedAt` | `int` | Epoch-ms purchase time; becomes `grantedAt` |
| `expiresAt` | `int?` | Epoch-ms expiry for subscriptions, `null` for consumables and non-expiring grants |
| `pendingFinish` | `bool` | Whether the transaction still needs StoreKit finish / Play acknowledge |
| `receipt` | `String?` | Raw receipt or token, carried for server-side validation |

The `pendingFinish` flag is advisory in this package: the service does not branch on it, it simply returns the outcome so the caller can finish it. That is why the class documentation states that pending finishes *must* be completed via `finishPurchase` — the obligation lives with the caller, and the example app models it with an explicit pending list that is drained by the finish button.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L22-L55), [example/lib/main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L111-L136)

## PurchaseState: The Vocabulary the Port Speaks

The port does not speak in entitlement states; it speaks in `PurchaseState`, a seven-value enum that describes what happened on the store side. Keeping this vocabulary separate from `EntitlementState` is what allows the service to own the mapping policy — the adapter reports facts, the service decides what they mean for gating.

| `PurchaseState` | Store-side meaning | Maps to entitlement state |
|---|---|---|
| `purchased` | Completed purchase | `active` |
| `restored` | Replayed from history | `active` |
| `pending` | Awaiting parental approval or payment retry | `pending` (never gates) |
| `expired` | Already lapsed, typically seen at restore | `expired` |
| `revoked` | Refund or chargeback | `revoked` (preserved verbatim) |
| `cancelled` | User cancelled | `pending` if returned; adapters *should* raise instead |
| `failed` | Store-side failure | `pending` if returned; adapters *should* raise instead |

The last two rows encode a design stance rather than an accident: cancellation and failure are error conditions, so an adapter is expected to throw a typed exception. If one is returned as a value anyway, the service parks it in a non-gating state, which is the safe failure mode. The full mapping table and its rationale belong to [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states).

Sources: [purchase_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/purchase_state.dart#L1-L9), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L170)

## Errors Across the Boundary

The port declares no checked exceptions, but the contract expects failures to surface as `SubscriptionException` — a value type with a stable machine-readable `code` and a human-readable `message`. Four named factories cover the expected store failures, and each maps to one code string that is stable across releases, which is what lets a UI branch on `error.code` without parsing prose.

| Factory | Machine code | When an adapter raises it |
|---|---|---|
| `SubscriptionException.cancelled()` | `cancelled` | The user dismissed the purchase sheet |
| `SubscriptionException.productUnavailable(id)` | `product_unavailable` | The id is not sold in this store or region |
| `SubscriptionException.storeUnavailable(detail)` | `store_unavailable` | The store cannot be reached |
| `SubscriptionException.pending()` | `pending` | The purchase will complete later |

The example app demonstrates the intended ergonomics: it arms the in-memory store with `setNextError`, triggers a purchase, and renders `'${error.code}: ${error.message}'` verbatim in a banner — no translation layer, no error taxonomy of its own. The complete taxonomy, including how a raised error grants no entitlement, is documented in [Typed Error Taxonomy and Stable Machine Codes](16-typed-error-taxonomy-and-stable-machine-codes).

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L92), [example/lib/main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L152-L166)

## Invariants an Adapter Must Honor

The contract's prose is short, but each sentence is a testable obligation. Read together, they define conformance for any adapter — the shipped in-memory one included.

| Invariant | Obligation on the adapter | Where it is pinned |
|---|---|---|
| Order and omission | `fetchProducts` preserves request order and omits unknown ids silently | U1 subject asserts `['boost.one', 'pro.monthly']` from a reordered request |
| Typed failure | A purchase outside the catalog raises `product_unavailable`, not a generic error | U11 subject asserts the code |
| Honest outcomes | `expired` and `revoked` are reported as themselves, never flattened to `pending` | FR-004 / FR-006 |
| Idempotent finish | Finishing the same transaction twice acknowledges once | U3 subject asserts `store.finished == ['txn-u3']`; U11 asserts `['txn-11a']` |
| Unmodifiable restore | `restore()` hands back a view callers cannot mutate | U11 subject expects `throwsUnsupportedError` on `add` |
| Placeholder tolerance | An empty `productId` is corrected from the request by the service, not the adapter | FR-002, handled in `SubscriptionService.purchase` |

The placeholder rule is worth dwelling on because it inverts the usual direction of authority. The service comment states it plainly: the store outcome is authoritative *except* when the adapter returns an empty product id, in which case the request's `productId` is the contract. This is a pragmatic accommodation for adapters whose platform API does not echo the product id back in the transaction payload.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L96-L109), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L51-L74), [u11_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u11_subject.dart#L29-L79)

## The Service as a Thin Consumer

The service holds the port as a public final field and delegates without embellishment. `products` is a one-line forward; `finishPurchase` unwraps the transaction id and forwards; `restoreFor` forwards then re-grants one entitlement per returned purchase. Only `purchase` adds logic, and that logic is confined to the placeholder correction and the entitlement mapping. This thinness is the point: the port carries no state, no caching, and no clock, so an adapter can be swapped without touching entitlement semantics.

```mermaid
classDiagram
    class SubscriptionStorePort {
        <<abstract>>
        +fetchProducts(List~String~ ids) Future~List~Product~~
        +purchase(PurchaseRequest request) Future~StorePurchase~
        +restore() Future~List~StorePurchase~
        +finishPurchase(String transactionId) Future~void~
    }
    class InMemorySubscriptionStore {
        +Map~String,Product~ catalog
        +List~StorePurchase~ ownedPurchases
        +Object nextOutcome
        +List~String~ finished
        +setNextPurchase(StorePurchase)
        +setNextError(SubscriptionException)
        +addOwned(StorePurchase)
    }
    class SubscriptionService {
        +SubscriptionStorePort store
        +int Function() now
        +products(List~String~ ids)
        +purchase(PurchaseRequest request)
        +finishPurchase(StorePurchase purchase)
        +restoreFor(String userId)
    }
    SubscriptionStorePort <|.. InMemorySubscriptionStore
    SubscriptionService --> SubscriptionStorePort : delegates to
```

Composition follows the same shape: `registerSubscriptionDependencies` binds `SubscriptionStorePort` as a lazy singleton — falling back to `InMemorySubscriptionStore` when no store is injected — and constructs the service from that resolution, so a real adapter is honored by construction. That wiring is covered in [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode).

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L91), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L5-L48)

## What the Contract Does Not Carry

Three absences are deliberate and worth stating, because they define the boundary as much as the methods do. The port has no clock — expiry math is the service's job against an injectable `now`. It has no user identity parameter on `restore`, because the store already scopes history to the current signed-in user; attribution is applied by `restoreFor(userId)` on the way back. And it has no batching, pagination, or streaming surface: `fetchProducts` takes the full id list and `restore` returns the full history, which is sufficient for the entitlement re-grant use case and keeps adapters simple.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L109), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L30-L38), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L84-L91)

## Where to Go Next

The port is the input side of the system; the types it produces are the subject of [Domain Model: Product, Purchase, Entitlement, Snapshot and the State Enums](9-domain-model-product-purchase-entitlement-snapshot-and-the-state-enums). To see how a returned `StorePurchase` becomes a gate decision, continue to [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states). For the reference implementation's scripting surface in full, read [The Scriptable In-Memory Store as Test Seam and Reference Adapter](17-the-scriptable-in-memory-store-as-test-seam-and-reference-adapter), and when you are ready to implement the port against a real platform, [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling) walks the same four methods with platform-specific obligations.