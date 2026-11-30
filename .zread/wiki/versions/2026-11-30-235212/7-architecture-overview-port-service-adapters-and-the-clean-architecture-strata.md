This page explains how `zuraffa_subscriptions` is put together: which layer owns which decision, where the dependency arrows point, and why the package contains **two distinct clean-architecture stacks** that never touch each other. Everything an app developer needs to know before writing a store adapter or gating a feature starts here. The page deliberately stays at the structural level — the contract's individual methods, the entity fields, and the state-derivation math each get their own page.

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L1-L6), [README.md](README.md#L1-L15)

## The One-Sentence Architecture

A **port** describes what a store can do, a **service** turns store transactions into domain entitlements, and **adapters** are the only code that knows a real store exists. The package ships one reference adapter (in-memory, fully scriptable) and expects StoreKit 2 and Play Billing adapters to arrive as federated sibling packages. The dependency rule is the whole architecture: `domain` imports nothing from `data`, and `data` imports `domain`.

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L1-L17), [README.md](README.md#L12-L15)

## The Dependency Rule, Drawn

Read the diagram bottom-up: arrows point *inward* toward `domain`. The service sits in the middle and depends on the port, never on a concrete store. Adapters sit outside and depend on the port. That inversion is the reason a test can drive the entire purchase-to-entitlement loop with no platform channel, no device, and no network.

```mermaid
graph TD
    subgraph App["App / UI layer"]
        UI["Feature gating<br/>hasEntitlement / snapshotFor"]
    end

    subgraph Core["Service layer (hand-written)"]
        SVC["SubscriptionService<br/>map + derive + snapshot"]
        DI["registerSubscriptionDependencies<br/>composition root"]
    end

    subgraph Domain["Domain layer — depends on nothing"]
        PORT["SubscriptionStorePort<br/>abstract"]
        ENT["Entitlement / Product<br/>Purchase / Snapshot"]
        ENUM["EntitlementState<br/>PurchaseState"]
        ERR["SubscriptionException"]
    end

    subgraph Data["Data layer — depends on domain"]
        MEM["InMemorySubscriptionStore<br/>reference adapter"]
    end

    subgraph Siblings["Federated siblings (not in this repo)"]
        SK["storekit2 adapter"]
        PB["play billing adapter"]
    end

    UI --> SVC
    SVC --> PORT
    SVC --> ENT
    SVC -.-> MEM
    DI --> SVC
    DI --> PORT
    MEM ..implements..> PORT
    SK ..implements..> PORT
    PB ..implements..> PORT
    PORT --> ENT
    PORT --> ERR
```

The dotted `implements` edges are the only place concrete stores appear. Note that `SubscriptionService` holds a `SubscriptionStorePort` field, and its constructor falls back to `InMemorySubscriptionStore()` only when no adapter is supplied — the default is a convenience, not a hidden dependency.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L110), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L5-L6)

## The Two Strata in This Package

Here is the structural fact most newcomers miss. The package contains **two complete clean-architecture stacks**, generated at different times by different tools, and they are wired to different composition roots. The subscription stack is the product. The CRUD stack is scaffolding that the Zuraffa generator (`zfa`) emits for the `Entitlement` entity and that exists to satisfy the ecosystem's data conventions.

| Dimension | Subscription strata (hand-written) | CRUD strata (generated) |
| --- | --- | --- |
| Public export | Yes — the barrel exports the port, service, entities, enums | No — nothing under `src/di` or `src/data/repositories` is exported |
| Entry point | `SubscriptionService` | `setupDependencies(getIt)` |
| Composition root | `registerSubscriptionDependencies` in the service file | `src/di/index.dart` |
| Port / abstraction | `SubscriptionStorePort` | `EntitlementRepository`, `EntitlementDataSource` |
| Concrete implementation | `InMemorySubscriptionStore` | `EntitlementRemoteDataSource`, `EntitlementMockDataSource` |
| Use cases | None — the service *is* the use case | Five `UseCase` classes (create/get/getList/update/delete) |
| Editable | Yes | No — every file is marked `GENERATED - DO NOT EDIT` |
| Purpose | Purchase → entitlement mapping and gating | Ecosystem CRUD plumbing and mock certification |

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27), [di/index.dart](packages/zuraffa_subscriptions/lib/src/di/index.dart#L1-L18), [create_entitlement_usecase.dart](packages/zuraffa_subscriptions/lib/src/domain/usecases/entitlement/create_entitlement_usecase.dart#L1-L23)

## Anatomy of the Subscription Strata

The subscription path is four hops at most. `products` is a pure pass-through to the port; `purchase` and `restoreFor` are the only two methods that *write* entitlements, and both funnel through the same private mapper; the read methods never mutate, they re-derive.

```mermaid
sequenceDiagram
    participant App
    participant Svc as SubscriptionService
    participant Port as SubscriptionStorePort
    participant Mem as Map _entitlements

    App->>Port: fetchProducts(ids)
    Port-->>App: List<Product>
    App->>Svc: purchase(PurchaseRequest)
    Svc->>Port: purchase(request)
    Port-->>Svc: StorePurchase
    Svc->>Svc: _mapToEntitlement(effective, userId)
    Svc->>Mem: _entitlements[id] = entitlement
    Svc-->>App: StorePurchase (effective)
    App->>Svc: finishPurchase(purchase)
    Svc->>Port: finishPurchase(transactionId)
    App->>Svc: hasEntitlement(userId, productId)
    Svc->>Svc: entitlementsFor → _deriveState(stamp)
    Svc-->>App: bool
```

Two structural details are worth internalizing. First, the service keeps entitlements in an **in-memory `Map` keyed by entitlement id** — there is no persistence layer in the subscription path, which is why `restoreFor` re-grants from the store rather than loading from disk. Second, `purchase` normalizes an adapter that returns an empty `productId` by substituting the request's `productId`, treating the request as the contract when the adapter is a stub.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L40-L91), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L33-L34)

## The Layer-by-Layer Contract

Each layer exposes a deliberately narrow surface. The table below is the map you will return to when deciding where new code belongs.

| Layer | Path | Key types | May depend on | Rule of thumb |
| --- | --- | --- | --- | --- |
| Domain — contract | `src/domain/store/` | `SubscriptionStorePort`, `PurchaseRequest`, `StorePurchase`, `SubscriptionException` | entities, enums | Platform-neutral vocabulary only |
| Domain — model | `src/domain/entities/` | `Product`, `Purchase`, `Entitlement`, `EntitlementSnapshot`, `EntitlementState`, `PurchaseState` | nothing | Pure data, Zorphy-generated |
| Service | `src/subscription_service.dart` | `SubscriptionService`, `registerSubscriptionDependencies` | domain + in-memory default | All mapping and clock logic lives here |
| Data — adapter | `src/data/store/` | `InMemorySubscriptionStore` | domain | Implements the port, adds scripting seams |
| Data — CRUD | `src/data/datasources/`, `src/data/repositories/` | `EntitlementDataSource`, `DataEntitlementRepository` | domain | Generated, do not edit |
| DI | `src/di/` | `getIt`, `setupDependencies` | everything | Generated composition root |

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L1-L55), [entitlement.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.dart#L10-L19), [data_entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/data/repositories/data_entitlement_repository.dart#L10-L15)

## What the Public Barrel Actually Exposes

The barrel is the architecture's front door, and its contents are a statement of intent: seven exports, all of them subscription-path types. The generated CRUD stack is implemented in the package but is **not** part of the published surface. If you are looking for `EntitlementRepository` from an app, you will not find it — that is by design.

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

## Composition: Two Roots, One Locator

Both stacks register onto the same `GetIt` instance, but through different doors. `registerSubscriptionDependencies` is hand-written and lives beside the service; it binds the port to an adapter (defaulting to in-memory) and then constructs the service with that port. The generated root `setupDependencies` registers use cases first, then data sources, then simulation bindings — in that order, because use-case factories resolve `EntitlementRepository` lazily at first access rather than at registration time.

```mermaid
graph LR
    GI["GetIt.instance"]
    subgraph Hand["Hand-written root"]
        R1["registerSubscriptionDependencies"]
    end
    subgraph Gen["Generated root"]
        R2["setupDependencies"]
        R3["registerAllUseCases"]
        R4["registerAllDataSources"]
        R5["registerSimulationBindings"]
    end
    GI --> R1
    GI --> R2
    R2 --> R3
    R2 --> R4
    R2 --> R5
    R5 -.->|"if kSimulationMode"| SWAP["unregister EntitlementDataSource<br/>register EntitlementMockDataSource"]
```

The simulation binding is the only generated binding that inspects a compile-time flavor flag: it returns immediately unless `kSimulationMode` is true, and when it is true it **unregisters** the remote data source before registering the mock. That unregister-then-register pattern is how a build-time define swaps the data layer without touching call sites.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205), [di/index.dart](packages/zuraffa_subscriptions/lib/src/di/index.dart#L11-L16), [entitlement_simulation_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/entitlement_simulation_datasource_di.dart#L12-L19)

## Why the In-Memory Store Is an Architectural Seam, Not a Mock

`InMemorySubscriptionStore` earns its place in `data/` rather than `test/` because it is the **reference adapter**: it proves the port is implementable in pure Dart with no platform channel, and it is the default the service falls back to. Its scripting surface is what makes the service testable at the architectural boundary — you set the next outcome or the next error, seed owned purchases for restore, and inspect what was finished.

| Scripting member | Type | Architectural role |
| --- | --- | --- |
| `setNextPurchase(StorePurchase)` | command | Script the next `purchase` result |
| `setNextError(SubscriptionException)` | command | Script the next `purchase` throw |
| `addOwned(StorePurchase)` | command | Seed history for `restore` |
| `nextOutcome` | readable field | Observe/reset the pending script |
| `ownedPurchases`, `finished`, `catalog` | readable fields | Observe adapter-side effects |

Two behaviors encode the contract rather than the test: an unknown `productId` throws `productUnavailable` before the script is consumed, and `finishPurchase` is idempotent by guarding on a `finished` list. Both mirror requirements the real adapters must also honor.

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L35-L48), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L58-L82)

## Where the Behavioral Contract Lives

The architecture is pinned by a spec, not by prose. `specs/001-subscription-port/spec.md` declares the feature's user stories and acceptance scenarios, and the service's inline comments cite requirement IDs (FR-002, FR-004 through FR-007) directly at the mapping and derivation sites. That traceability is why the mapping table in `_mapToEntitlement` and the revoked short-circuit in `_deriveState` can be read as executable contract rather than implementation detail.

Sources: [spec.md](specs/001-subscription-port/spec.md#L1-L16), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L162)

## Where to Go Next

Follow the dependency arrows outward from the center. Start with the contract itself in [The Store Port Contract: Products, Purchase, Restore, Finish](8-the-store-port-contract-products-purchase-restore-finish), then read the vocabulary the contract traffics in via [Domain Model: Product, Purchase, Entitlement, Snapshot and the State Enums](9-domain-model-product-purchase-entitlement-snapshot-and-the-state-enums). To understand which files are yours to edit, continue to [Generated Code Boundaries: Zorphy Entities, JSON Parts and DO-NOT-EDIT Zones](10-generated-code-boundaries-zorphy-entities-json-parts-and-do-not-edit-zones). For the service's public surface, jump to [Anatomy of the Subscription Service API](11-anatomy-of-the-subscription-service-api). To see how a federated sibling adapter is written against the port, read [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling), and for the wiring mechanics behind both composition roots see [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode).