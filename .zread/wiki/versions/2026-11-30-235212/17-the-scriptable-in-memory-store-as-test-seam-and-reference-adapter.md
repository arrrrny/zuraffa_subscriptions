The `InMemorySubscriptionStore` is the pure-Dart default implementation of the `SubscriptionStorePort`. It plays two roles at once: it is the **scriptable fake** that lets every test drive the subscription service deterministically, and it is the **reference adapter** whose observable behavior defines the contract any real StoreKit 2 or Play Billing adapter must honor. This page dissects its fields, its scripting surface, its four port methods, and the exactly-once semantics that make it a reliable seam — then shows how the service, the composition root, the example app, and the TDD subject suite all lean on it.

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L5-L33), [spec.md](specs/001-subscription-port/spec.md#L61-L71)

## Why a Scriptable Store Exists
The architecture deliberately separates an abstract **port** from its **adapters**. The domain defines `SubscriptionStorePort` with four operations — `fetchProducts`, `purchase`, `restore`, and `finishPurchase` — and real platform adapters (StoreKit 2, Play Billing) are federated sibling packages that live outside this repository. Because the port is the only seam the service depends on, the package ships one in-repo implementation: a fully scriptable, in-memory store that requires no platform channels, no native SDKs, and no network. The specification frames this as User Story 3 (Priority P2): a test author scripts the catalog, the next purchase outcome, the owned-purchase history, and the finish log, while the typed error taxonomy travels unchanged from the port through the service. The store is therefore simultaneously the **test seam** and the **reference contract** every real adapter is measured against.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L110), [spec.md](specs/001-subscription-port/spec.md#L61-L71)

The relationship between the port, the in-memory reference adapter, the service, and the federated real adapters is shown below. The service depends only on the port; the in-memory store and any future platform adapter are interchangeable behind it.

```mermaid
graph TD
    Port["SubscriptionStorePort<br/>(abstract contract)"]
    Mem["InMemorySubscriptionStore<br/>(scriptable reference adapter)"]
    Svc["SubscriptionService<br/>(maps outcomes → entitlements)"]
    Real["StoreKit 2 / Play Billing adapters<br/>(federated siblings, out of repo)"]
    Test["Tests & TDD subjects<br/>(script the seam)"]

    Svc -->|depends on| Port
    Mem -.->|implements| Port
    Real -.->|implements| Port
    Test -->|constructs & scripts| Mem
    Test -->|injects| Svc
```

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L110), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38)

## Anatomy: Fields and Constructor
The store is a small, mutable state holder. Its entire public surface is four fields plus a single scripted-outcome slot, all initialized through one convenience constructor. The constructor takes a list of `Product` values and folds them into a `catalog` map keyed by `storeId`, so lookups by store id are constant-time and unknown ids are simply absent. The `nextOutcome` slot is seeded from an optional `initialOutcome`, falling back to a shared `unscriptedOutcome` constant so that the reset target and the default are literally the same value.

| Member | Type | Role |
| --- | --- | --- |
| `catalog` | `Map<String, Product>` | Products by `storeId`; answers `fetchProducts` and gates `purchase` |
| `ownedPurchases` | `List<StorePurchase>` | Accumulated purchases/restores; backs `restore` |
| `nextOutcome` | `Object` (`StorePurchase` \| `SubscriptionException`) | The one-shot scripted result for the next `purchase` |
| `finished` | `List<String>` | Idempotent log of acknowledged transaction ids |
| `unscriptedOutcome` | `static const StorePurchase` | The default/fallback outcome (`txn-default`) |

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L7-L33)

## The Scripting and Seeding Surface
Three small methods let a test author arrange the store's next behavior without touching the port contract. `setNextPurchase` arms a successful `StorePurchase` outcome; `setNextError` arms a typed `SubscriptionException` to be thrown; `addOwned` seeds the owned-purchase history that `restore` will later return. These are the only mutation points a test needs, and they map directly to the acceptance scenarios in the spec.

| Method | Parameter | Effect |
| --- | --- | --- |
| `setNextPurchase` | `StorePurchase` | The next `purchase` resolves with this purchase |
| `setNextError` | `SubscriptionException` | The next `purchase` throws this typed error |
| `addOwned` | `StorePurchase` | Appends to `ownedPurchases` (restore history / prior ownership) |

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L35-L48), [spec.md](specs/001-subscription-port/spec.md#L73-L77)

## The Four Port Methods
Each port method is implemented with the minimum behavior needed to be a faithful reference. `fetchProducts` walks the requested ids and returns the catalog entries that exist, preserving request order and dropping unknown ids. `restore` returns an **unmodifiable** view of the accumulated owned purchases, so callers cannot mutate the store's internal history. `finishPurchase` appends the transaction id to the `finished` log only if it is not already present, making acknowledgement idempotent at the port level.

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L50-L82)

The `purchase` method is the only one with real control flow, and it is the heart of the reference contract. The sequence below traces a single call: catalog gating first, then one-shot consumption of the scripted outcome, then either a thrown typed error or an accumulated successful purchase.

```mermaid
sequenceDiagram
    participant C as Caller
    participant S as InMemorySubscriptionStore
    C->>S: purchase(request)
    alt productId not in catalog
        S-->>C: throw SubscriptionException.productUnavailable
    else product in catalog
        S->>S: outcome = nextOutcome
        S->>S: nextOutcome = unscriptedOutcome (reset)
        alt outcome is SubscriptionException
            S-->>C: throw outcome (scripted error)
        else outcome is StorePurchase
            S->>S: ownedPurchases.add(purchase)
            S-->>C: return purchase
        end
    end
```

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L58-L71)

## Exactly-Once Scripting and the Unscripted Fallback
The subtle, load-bearing detail is the **consume-then-reset** pattern. When `purchase` runs, it reads `nextOutcome` into a local, then immediately reassigns `nextOutcome = unscriptedOutcome` before acting on the value. This guarantees the scripted outcome fires for exactly one call; every subsequent call resolves with the shared default (`txn-default`) unless the test re-arms it. Because the fallback and the reset are the *same* constant, there is no drift between "what a fresh store does" and "what a consumed store does." The TDD subject `U11` pins this precisely: after a scripted `cancelled` error is consumed by one call, the next call resolves with `txn-default`.

| Call | `nextOutcome` before | Result | `nextOutcome` after |
| --- | --- | --- | --- |
| 1st (scripted error armed) | `SubscriptionException` | throws the error | `unscriptedOutcome` |
| 2nd (no re-arm) | `unscriptedOutcome` | returns `txn-default` purchase | `unscriptedOutcome` |

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L20-L27), [u11_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u11_subject.dart#L46-L62)

## Using the Store as a Test Seam
The `SubscriptionService` constructor defaults its `store` to a fresh `InMemorySubscriptionStore()` when none is injected, and its `now` clock defaults to the wall clock — both are injectable for tests. This means a test can construct a service with a scripted store and a pinned clock, then drive the full purchase-to-entitlement flow with no platform dependency. The shipped suite demonstrates the whole scripting vocabulary: seeding a catalog via `storeWithCatalog()`, arming a typed error with `setNextError(SubscriptionException.cancelled())`, seeding restore history with `addOwned(...)`, scripting a purchase outcome with `setNextPurchase(...)`, and asserting the idempotent finish log via `store.finished`.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L36-L38), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L18-L20)

The TDD subject files apply the same seam per behavior. `U2` scripts attributed, anonymous, and placeholder-product purchases; `U3` scripts a purchase then finishes it twice to prove idempotence; `U6` scripts a `revoked` outcome and advances the clock to prove the revoked state is preserved verbatim; `U10` injects the store into the composition root and asserts the service resolves the identical instance. In every case the store is the deterministic input and the observable output is the declared contract.

Sources: [u2_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u2_subject.dart#L31-L70), [u3_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u3_subject.dart#L30-L48), [u6_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u6_subject.dart#L30-L71)

## The Reference Adapter Contract
Because the in-memory store is the only in-repo implementation, it *is* the executable specification for what a real adapter must do. The spec's FR-011 enumerates the four obligations, and each maps to a concrete line of the implementation. A real StoreKit 2 or Play Billing adapter is considered conformant only if it reproduces these observable behaviors behind the same port.

| Obligation (FR-011) | Reference behavior | Real-adapter implication |
| --- | --- | --- |
| Catalog gating | Purchase for an id outside the catalog raises `product_unavailable` | Reject unknown/unavailable product ids with the same typed code |
| Exactly-once scripting | A scripted outcome is consumed by one call, then the default stands | Each purchase resolves once; no replay of a prior result |
| Unmodifiable restore | `restore` returns an unmodifiable view of owned purchases | Callers cannot mutate the adapter's internal history |
| Idempotent finish | Finishing the same transaction twice logs it once | Acknowledge/finish must be safe to call repeatedly |

Sources: [spec.md](specs/001-subscription-port/spec.md#L137-L142), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L50-L82)

The typed error taxonomy is part of this contract too. The `SubscriptionException` factories (`cancelled`, `product_unavailable`, `store_unavailable`, `pending`) are defined on the port and travel unchanged through the service; the in-memory store raises them verbatim, and a real adapter is expected to raise the same stable machine codes rather than inventing new ones. For the full guide to building a conformant platform adapter, see [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling).

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L92), [spec.md](specs/001-subscription-port/spec.md#L116-L122)

## Wiring: Composition Root and the Example App
The store is also the default in production wiring. `registerSubscriptionDependencies` registers the store port and the `SubscriptionService` as lazy singletons on a `GetIt` instance, defaulting the store to a fresh `InMemorySubscriptionStore()` when none is injected — so an app that does not yet have a real adapter still runs end to end. The example app makes this explicit: it seeds a small catalog, registers the dependencies with that store, and drives products, purchase, finish, restore, snapshot, and a verbatim `SubscriptionException` banner. Its `_simulateError` handler arms the store with `setNextError(...)` and immediately attempts a purchase, showing the scripting seam in action inside a running UI.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L17-L43)

The store is exported from the package's public library alongside the port and the service, so both tests and downstream adapters can construct and script it without reaching into internal paths. This public surface is what makes the seam usable from the example, the test suite, and the TDD subjects alike.

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

## Where to Go Next
Now that the reference adapter and its scripting seam are clear, the natural progression is to see how a real platform adapter honors the same contract in [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling), then how the composition root and simulation mode choose between the in-memory default and generated bindings in [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode). To understand how the store's outcomes become entitlement states, read [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states); for the full lifecycle of attribution and idempotent finishing, see [Attribution, Restoration and Idempotent Finishing](14-attribution-restoration-and-idempotent-finishing). The behavioral contract these tests encode is documented in [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids) and [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes).