The `zuraffa_subscriptions` package is deliberately engineered as a **pure-Dart contract and domain layer**: it defines the abstract `SubscriptionStorePort`, maps store outcomes into clock-derived `Entitlement` objects via `SubscriptionService`, and ships a scriptable `InMemorySubscriptionStore` as its default test seam. In production mobile and desktop applications, however, actual purchases are processed by native platform billing engines—Apple's **StoreKit 2** on iOS and macOS, and Google's **Play Billing Library** on Android. Rather than coupling the core Dart package to Flutter platform channels or native SDKs, the architecture mandates that real billing transports live in **federated sibling packages** (such as `packages/zuraffa_subscriptions_storekit2` and `packages/zuraffa_subscriptions_play_billing`) that implement `SubscriptionStorePort` and inject cleanly into `SubscriptionService` or `registerSubscriptionDependencies`. This guide details the federated package topology, the bidirectional mapping between native SDK types and the Dart port contract, and a step-by-step blueprint for implementing, validating, and composing a production store adapter without touching a single line of core package logic.
Sources: [README.md](README.md#L8-L18), [PUBLISH.md](PUBLISH.md#L7-L12), [spec.md](specs/001-subscription-port/spec.md#L156-L163)

## Why Real Adapters Live in Federated Siblings

The boundary between `zuraffa_subscriptions` and platform billing SDKs is enforced by the package's dependency manifest and behavioral specification. `packages/zuraffa_subscriptions/pubspec.yaml` declares zero Flutter or native platform dependencies, depending only on pure-Dart packages (`get_it`, `json_annotation`, `zorphy_annotation`, and `zuraffa`), which ensures the domain model, clock derivation, and entitlement gating logic remain 100% portable across VM tests, server-side environments, and Flutter applications. Consequently, the specification explicitly records under **Assumptions** and **API Surface Contracts** that platform transports for StoreKit 2 and Play Billing are implemented as federated sibling packages outside the core repository structure. Because `SubscriptionService` depends strictly on the `SubscriptionStorePort` abstraction and accepts an optional `store` parameter in both its constructor and `registerSubscriptionDependencies`, dropping in a federated sibling adapter requires zero changes to `SubscriptionService` or the application's feature-gating code.
Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L1-L16), [spec.md](specs/001-subscription-port/spec.md#L156-L163), [spec.md](specs/001-subscription-port/spec.md#L186-L192), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38)

The diagram below illustrates how federated sibling packages bridge native platform SDKs to the pure-Dart domain core. Both `ZuraffaStoreKit2Store` (targeting iOS and macOS via Swift `StoreKit`) and `ZuraffaPlayBillingStore` (targeting Android via Kotlin `BillingClient`) sit outside `zuraffa_subscriptions`, depend only on the published `zuraffa_subscriptions` contract, and satisfy `SubscriptionStorePort` so that `SubscriptionService` can map their returned `StorePurchase` objects into domain `Entitlement` records.
```mermaid
graph TD
    subgraph CorePkg["zuraffa_subscriptions (Pure Dart Core)"]
        Port["SubscriptionStorePort<br/>(fetchProducts / purchase / restore / finishPurchase)"]
        Svc["SubscriptionService<br/>(purchase → Entitlement, clock derivation)"]
        Di["registerSubscriptionDependencies(GetIt, {store})"]
        Mem["InMemorySubscriptionStore<br/>(Default / Simulator / Unit Test Seam)"]
    end

    subgraph Siblings["Federated Sibling Packages (Out-of-Core)"]
        SK["zuraffa_subscriptions_storekit2<br/>(iOS / macOS)"]
        PB["zuraffa_subscriptions_play_billing<br/>(Android)"]
    end

    subgraph Native["Native Platform Billing Engines"]
        StoreKit["Apple StoreKit 2<br/>(Swift: Product, Transaction, VerificationResult)"]
        Play["Google Play Billing<br/>(Kotlin: BillingClient, ProductDetails, Purchase)"]
    end

    Svc -->|depends only on| Port
    Di -->|injects| Port
    Mem -.->|implements| Port
    SK -.->|implements| Port
    PB -.->|implements| Port
    SK -->|depends on| CorePkg
    PB -->|depends on| CorePkg
    SK -->|Platform Channel / Pigeon / FFI| StoreKit
    PB -->|Platform Channel / Pigeon / FFI| Play
    Di -.->|swapped in production| SK
    Di -.->|swapped in production| PB
```
Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L1-L27), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L17-L43)

## Federated Package Topology and Naming Convention

Within the Zuraffa monorepo and release ecosystem, federated adapters follow the naming convention `zuraffa_subscriptions_<platform>` (for example, `zuraffa_subscriptions_storekit2` and `zuraffa_subscriptions_play_billing`). While `zuraffa_subscriptions` is currently the sole package in `packages/`, both the root `README.md` and `PUBLISH.md` explicitly reserve the `packages/zuraffa_subscriptions_<platform>` directory namespace for these sibling packages and confirm that standard `pub` dependency overrides (`dependency_overrides`) do not require special conversion when sibling packages are published to `pub.dev`. Because every package in the Zuraffa fleet shares a unified mono-version policy, a federated sibling declares `version: 7.6.1` and depends on `zuraffa_subscriptions: ^7.6.1`, ensuring binary and API alignment across the entire dependency graph.
Sources: [README.md](README.md#L8-L18), [PUBLISH.md](PUBLISH.md#L7-L12), [PUBLISH.md](PUBLISH.md#L31-L38), [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L1-L16)

The table below compares the structural responsibilities, platform runtimes, and manifest configurations of the two federated sibling adapters alongside the core package. Note that only the federated siblings declare `flutter` in `environment` and `dependencies`, because invoking native billing APIs requires Flutter's `StandardMethodCodec` or Pigeon messaging over `MethodChannel`.
Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L9-L16), [example/pubspec.yaml](packages/zuraffa_subscriptions/example/pubspec.yaml#L6-L19)

| Package / Dimension | `zuraffa_subscriptions` (Core) | `zuraffa_subscriptions_storekit2` (Sibling) | `zuraffa_subscriptions_play_billing` (Sibling) |
| --- | --- | --- | --- |
| **Target Platforms** | All (Pure Dart / Flutter / Server) | iOS, macOS | Android |
| **Native Engine** | None (`InMemorySubscriptionStore`) | Apple StoreKit 2 (`Transaction`, `Product`) | Google Play Billing (`BillingClient`) |
| **Flutter Dependency** | None (Pure Dart) | `flutter` (`services.dart`) + `zuraffa_subscriptions` | `flutter` (`services.dart`) + `zuraffa_subscriptions` |
| **Primary Export Class** | `InMemorySubscriptionStore` | `StoreKit2SubscriptionStore` | `PlayBillingSubscriptionStore` |
| **Composition Usage** | Default fallback in `SubscriptionService` | `SubscriptionService(store: StoreKit2SubscriptionStore())` | `SubscriptionService(store: PlayBillingSubscriptionStore())` |
| **Repo Location** | `packages/zuraffa_subscriptions` | `packages/zuraffa_subscriptions_storekit2` | `packages/zuraffa_subscriptions_play_billing` |
Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L1-L16), [example/pubspec.yaml](packages/zuraffa_subscriptions/example/pubspec.yaml#L9-L19), [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

## Mapping Native StoreKit 2 and Play Billing Types to the Port Contract

A federated adapter acts as an **anti-corruption layer** that translates platform-specific SDK objects into the four port value types: `Product`, `PurchaseRequest`, `StorePurchase`, and `SubscriptionException`. To implement this translation accurately, an adapter author must understand how each field in the Dart contract maps to StoreKit 2 and Play Billing primitives, and how platform-specific lifecycle states collapse into the seven-value `PurchaseState` enum.
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L4-L55), [product.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/product/product.dart#L9-L19), [purchase_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/purchase_state.dart#L1-L9)

The sequence diagram below traces a purchase call originating in Flutter/Dart, crossing the platform channel into native Swift (StoreKit 2) or Kotlin (Play Billing), and returning a mapped `StorePurchase` that `SubscriptionService` converts into an attributed `Entitlement`.
```mermaid
sequenceDiagram
    participant App
    participant Svc as SubscriptionService
    participant Adapter as Federated Store Adapter
    participant Native as Native SDK (StoreKit 2 / Play Billing)

    App->>Svc: purchase(PurchaseRequest(productId, oldPurchaseId?, appAccountUserId?))
    Svc->>Adapter: purchase(request)
    Adapter->>Native: purchase(productId, oldPurchaseId?, appAccountUserId?)
    alt User cancels or store unreachable
        Native-->>Adapter: NSError / BillingResult (USER_CANCELED / SERVICE_UNAVAILABLE)
        Adapter-->>Svc: throw SubscriptionException (cancelled / store_unavailable / pending)
        Svc-->>App: Propagates typed error (no entitlement granted)
    else Purchase succeeds or is pending
        Native-->>Adapter: Transaction / Purchase (id, token, state, timestamps)
        Adapter->>Adapter: Map to StorePurchase(transactionId, productId, state, purchasedAt, expiresAt, pendingFinish, receipt)
        Adapter-->>Svc: StorePurchase
        Svc->>Svc: _mapToEntitlement(effective, userId: request.appAccountUserId)
        Svc-->>App: StorePurchase + active/pending Entitlement
    end
```
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L109), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L51-L74)

### Cross-Platform Field and State Mapping Reference

Every field of `Product` and `StorePurchase` carries strict unit and semantic requirements in `zuraffa_subscriptions`—most notably **epoch milliseconds (`int`)** for all timestamps (`purchasedAt`, `expiresAt`) and **micros (`int`)** for `Product.priceMicros` (where `1,000,000` micros equals `1.00` currency unit). Native SDKs use different primitives: StoreKit 2 exposes `Date` objects and `Decimal` prices, while Play Billing v5+ exposes `Long` epoch milliseconds (`purchaseTime`, `subscriptionReplacementDetails`) and `String` formatted prices with `priceAmountMicros` (available on `ProductDetails.PricingPhase` in Play Billing). The adapter is solely responsible for converting these native representations into the exact types expected by the core package.
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L4-L55), [product.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/product/product.dart#L9-L19), [example/lib/main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L206-L209)

| Core Dart Contract Element | Field / Enum Value | Apple StoreKit 2 (Swift) Mapping | Google Play Billing (Kotlin) Mapping | Adapter Obligation |
| --- | --- | --- | --- | --- |
| `Product.storeId` | `String` | `Product.id` (`String`) | `ProductDetails.productId` (`String`) | Exact store SKU / product ID string |
| `Product.priceMicros` | `int` | `product.price` (`Decimal`) × 1,000,000 | `pricingPhases.pricingPhaseList[0].priceAmountMicros` (`Long`) | Convert StoreKit `Decimal` to integer micros |
| `Product.currency` | `String` | `product.priceFormatStyle` / `Locale.currencyCode` | `pricingPhase.priceCurrencyCode` (`String`) | ISO 4217 currency code (`"USD"`) |
| `Product.period` | `String` | `subscription.period` (`Product.SubscriptionPeriod`) | `pricingPhase.billingPeriod` (`String`, ISO 8601 `P1M`) | Human-readable or ISO period string |
| `StorePurchase.transactionId` | `String` | `transaction.id` (`UInt64`.stringValue) | `purchase.orderId` / `purchase.purchaseToken` | Unique stable store identifier string |
| `StorePurchase.purchasedAt` | `int` (epoch ms) | `transaction.purchaseDate.timeIntervalSince1970 * 1000` | `purchase.purchaseTime` (`Long`, already epoch ms) | Convert Swift `Date` to integer epoch ms |
| `StorePurchase.expiresAt` | `int?` (epoch ms) | `transaction.expirationDate?.timeIntervalSince1970 * 1000` | `subscription` expiry from `queryPurchasesAsync` | `null` for consumables / non-expiring |
| `StorePurchase.pendingFinish` | `bool` | `!transaction.isVerified` / unconsumed in `finished` set | `!purchase.isAcknowledged` | `true` until native finish/acknowledge succeeds |
| `StorePurchase.receipt` | `String?` | Base64 JWS representation (`String`) | `purchase.originalJson` (String JSON payload) | Raw payload for backend receipt verification |
| `PurchaseState.purchased` | enum | `Transaction` verified & not expired / revoked | `Purchase.PurchaseState.PURCHASED` & `isAcknowledged` | Completed active purchase |
| `PurchaseState.restored` | enum | `Transaction.currentEntitlements` replay | `queryPurchasesAsync(QUERY Purchases)` | Replayed historical entitlement |
| `PurchaseState.pending` | enum | `Product.PurchaseResult.pending` | `Purchase.PurchaseState.PENDING` | Awaiting approval / cash payment; never gates |
| `PurchaseState.expired` | enum | `transaction.expirationDate < now` or `Product.SubscriptionInfo.RenewalInfo` | `queryPurchasesAsync` lapsed subscription | Store-reported lapse at restore time |
| `PurchaseState.revoked` | enum | `transaction.revocationDate != nil` | Voided purchases API / refund detection | Refund / chargeback; preserved verbatim by service |
| `SubscriptionException` | class | `StoreKitError.userCancelled`, `Product.PurchaseError` | `BillingClient.BillingResponseCode` switch | Map to stable `.code` strings |
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L4-L92), [product.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/product/product.dart#L9-L19), [spec.md](specs/001-subscription-port/spec.md#L165-L173)

## Step-by-Step Implementation of a Federated Adapter

Implementing a federated sibling adapter consists of five systematic phases, progressing from package scaffolding and platform channel setup to port implementation, conformance testing against the reference contract, and composition root wiring. The flowchart below visualizes the implementation path an intermediate developer follows when building `zuraffa_subscriptions_storekit2` or `zuraffa_subscriptions_play_billing`.
```mermaid
flowchart TD
    A([Start Federated Adapter]) --> B["1. Scaffold packages/zuraffa_subscriptions_<platform><br/>Depend on zuraffa_subscriptions ^7.6.1 + flutter"]
    B --> C["2. Define Platform Transport<br/>(MethodChannel / Pigeon between Dart & Swift/Kotlin)"]
    C --> D["3. Implement SubscriptionStorePort<br/>(fetchProducts, purchase, restore, finishPurchase)"]
    D --> E{"4. Native SDK Outcome Type?"}
    E -->|Success / Pending / Expired / Revoked| F["Map to StorePurchase<br/>(epoch-ms timestamps, pendingFinish, receipt)"]
    E -->|User Cancel / Unavailable / Store Offline| G["Throw SubscriptionException<br/>(cancelled / product_unavailable / store_unavailable / pending)"]
    F --> H["5. Verify Port Contract Invariants<br/>(Order preservation, unmodifiable restore, idempotent finish)"]
    G --> H
    H --> I["6. Compose in App / GetIt<br/>registerSubscriptionDependencies(getIt, store: adapter)"]
    I --> J([End: Production Entitlements Flow])
```
Sources: [README.md](README.md#L14-L18), [PUBLISH.md](PUBLISH.md#L8-L11), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L110)

### Phase 1: Scaffolding the Sibling Package and Public Barrel

Create `packages/zuraffa_subscriptions_<platform>/pubspec.yaml` with `environment.sdk` and `environment.flutter` constraints matching the fleet, a dependency on `zuraffa_subscriptions: ^7.6.1` and `flutter`, and the fleet-wide `dependency_overrides: xml: 7.1.0` policy. Crucially, do **not** copy or fork any internal classes from `zuraffa_subscriptions`; import the public barrel `package:zuraffa_subscriptions/zuraffa_subscriptions.dart`, which exports `SubscriptionStorePort`, `StorePurchase`, `PurchaseRequest`, `Product`, `PurchaseState`, and `SubscriptionException`. Your sibling package's public barrel should export only your concrete class (e.g., `StoreKit2SubscriptionStore implements SubscriptionStorePort`).
Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27), [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L9-L38), [example/pubspec.yaml](packages/zuraffa_subscriptions/example/pubspec.yaml#L9-L27)

### Phase 2: Implementing `fetchProducts` with Order Preservation and Omission

The port contract in `SubscriptionStorePort.fetchProducts(List<String> productIds)` requires returning `Future<List<Product>>` in the **exact order** of requested `productIds`, silently omitting any IDs that do not exist in the store or are unavailable in the current region. In StoreKit 2, calling `try await Product.products(for: productIds)` returns an unordered set of verified products that the adapter must re-index by `id` and iterate over `productIds`. In Play Billing, `queryProductDetailsAsync` returns a `QueryProductDetailsResult` whose `productDetailsList` must likewise be mapped by `productId` and filtered in the order of `productIds`.
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L95-L98), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L50-L56), [spec.md](specs/001-subscription-port/spec.md#L83-L86)

### Phase 3: Implementing `purchase` and Translating Failures to `SubscriptionException`

When `purchase(PurchaseRequest request)` is invoked, the adapter passes `request.productId`, `request.oldPurchaseId` (used on Android for subscription upgrade/downgrade replacement modes), and `request.appAccountUserId` (used on both platforms to tag the transaction for server-side fraud and receipt correlation) to the native billing engine. If the user dismisses the native payment sheet, the adapter **MUST** throw `SubscriptionException.cancelled()` rather than returning a `StorePurchase` with `PurchaseState.cancelled`. Likewise, network outages or store API failures **MUST** throw `SubscriptionException.storeUnavailable(detail)`, unavailable SKUs **MUST** throw `SubscriptionException.productUnavailable(productId)`, and asynchronous parental approval or slow payment processing **MUST** either throw `SubscriptionException.pending()` or return a `StorePurchase` with `PurchaseState.pending` (which `SubscriptionService` parks in non-gating `EntitlementState.pending`). Only genuine successful, expired, or revoked transactions should return a `StorePurchase` value.
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L4-L20), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L102), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L162)

### Phase 4: Implementing `restore` and Idempotent `finishPurchase`

In `restore()`, StoreKit 2 replays `Transaction.currentEntitlements` (verifying each result and mapping `revocationDate != nil` to `PurchaseState.revoked` and past `expirationDate` to `PurchaseState.expired`), while Play Billing calls `queryPurchasesAsync` for `ProductType.SUBS` and `ProductType.INAPP`. Following the reference contract in `InMemorySubscriptionStore.restore()`, the adapter **MUST** return an unmodifiable list (`List.unmodifiable(...)`) containing **all** owned transactions—including those reported as `expired` or `revoked`—so `SubscriptionService.restoreFor(userId)` can honestly map them to their respective `EntitlementState` values without losing lapsed history or revoking access.
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L104-L109), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L73-L82), [spec.md](specs/001-subscription-port/spec.md#L98-L103), [spec.md](specs/001-subscription-port/spec.md#L110-L115)

In `finishPurchase(String transactionId)`, the adapter calls `transaction.finish()` on the verified StoreKit 2 `Transaction` or `billingClient.acknowledgePurchase(purchaseToken)` on Android so the store stops issuing pending-transaction reminders. Just as `InMemorySubscriptionStore` guards `finishPurchase` against duplicate entries (`if (!finished.contains(transactionId))`), a production adapter **MUST** be idempotent: calling `finishPurchase` repeatedly for the same `transactionId` (for example, when an app retries after server-side receipt validation) must not throw duplicate-acknowledgement errors.
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L107-L109), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L77-L82), [spec.md](specs/001-subscription-port/spec.md#L96-L98), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L128-L136)

## Conformance Checklist and Troubleshooting Guide

Because `InMemorySubscriptionStore` is the executable reference specification (FR-011) and the TDD suite (`u1_test.dart` through `u11_test.dart`) pins all port behaviors, a federated sibling adapter is considered conformant if and only if it satisfies every invariant in the table below. When testing a real adapter on physical devices or emulators, consult the troubleshooting matrix to diagnose common platform channel and lifecycle discrepancies.
Sources: [spec.md](specs/001-subscription-port/spec.md#L137-L142), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L50-L83), [u11_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u11_subject.dart#L29-L104)

| Contract Invariant | Reference Behavior (`InMemorySubscriptionStore`) | Federated Adapter Conformance Rule | Common Pitfall & Troubleshooting |
| --- | --- | --- | --- |
| **Catalog Order & Omission** | Preserves `productIds` request order; omits unknown IDs | Index native results by ID and iterate `productIds` | Native SDKs return `Set`/`List` in arbitrary order; never pass raw native list back |
| **Catalog Gating on Purchase** | Throws `productUnavailable(id)` if `productId` not in catalog | Throw `SubscriptionException.productUnavailable(id)` if native lookup fails | Do not return a `StorePurchase` with `productId: ''` unless truly unknown; service only patches empty strings |
| **Typed Failure Taxonomy** | Throws `SubscriptionException` with stable `.code` | Catch native errors and wrap in `SubscriptionException` factories | Cancellation must throw `cancelled`, never return `PurchaseState.cancelled` |
| **Honest Lifecycle Reporting** | Reports `expired` and `revoked` as themselves | Map `revocationDate` → `revoked`; past `expirationDate` → `expired` | Filtering out expired/revoked items in `restore()` causes stale state in UI |
| **Epoch-Millisecond Timestamps** | Uses `int` epoch ms (`purchasedAt`, `expiresAt`) | Convert Swift `Date` via `.millisecondsSinceEpoch`; pass Kotlin `Long` | Passing `DateTime` objects or seconds instead of milliseconds breaks clock derivation |
| **Unmodifiable Restore** | Returns `List.unmodifiable(ownedPurchases)` | Wrap native mapped list in `List.unmodifiable(...)` | Returning a mutable growable list violates FR-011 |
| **Idempotent Finish** | Appends `transactionId` only if `!finished.contains(id)` | Track acknowledged/finished IDs or catch duplicate ack errors | Calling `acknowledgePurchase` twice on Play Billing returns error code 7 if unguarded |
| **Placeholder Product ID Tolerance** | Service replaces `productId == ''` with `request.productId` | Return actual `productId` whenever available | Only leave `productId` empty if the native payload genuinely omits it |
Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L109), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L50-L83), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L53-L65)

## Where to Go Next

Now that you understand how to build and validate a federated StoreKit 2 or Play Billing adapter, review [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode) to see how `registerSubscriptionDependencies` binds your sibling store onto `GetIt`. If you need to review the exact port method signatures and value object fields before writing your adapter, revisit [The Store Port Contract: Products, Purchase, Restore, Finish](8-the-store-port-contract-products-purchase-restore-finish) and [The Scriptable In-Memory Store as Test Seam and Reference Adapter](17-the-scriptable-in-memory-store-as-test-seam-and-reference-adapter). Finally, to see how your adapter's `StorePurchase` results are validated in the full purchase-to-gate loop, continue to [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states) and [Typed Error Taxonomy and Stable Machine Codes](16-typed-error-taxonomy-and-stable-machine-codes).