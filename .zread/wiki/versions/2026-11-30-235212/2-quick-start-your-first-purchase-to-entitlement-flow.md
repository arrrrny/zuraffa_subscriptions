This page walks you, step by step, through the smallest complete journey the `zuraffa_subscriptions` package supports: **load a catalog → make a purchase → finish it → read the resulting entitlement**. By the end you will have a runnable snippet that turns a store transaction into a gate you can check in your UI. The whole flow runs on the bundled, fully scriptable `InMemorySubscriptionStore`, so you need no real StoreKit 2 or Play Billing account to see it work. Every call shown here maps directly to the public API exported from the library entry point.

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L1-L28), [README.md](packages/zuraffa_subscriptions/README.md#L5-L20)

## Before You Begin

The package is published as `zuraffa_subscriptions` and requires a Dart SDK of `^3.11.0`; it pulls in `get_it`, `json_annotation`, `zorphy_annotation`, and the `zuraffa` core as regular dependencies. Add it to your `pubspec.yaml` under `dependencies`, then import the single library file — that one import re-exports the service, the store port, the in-memory store, all four domain entities, and both state enums, so you never need to reach into `src/` paths.

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L1-L16), [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

```dart
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';
```

The table below lists the only types a beginner needs to recognize before starting. Each is defined in the domain or store layer and surfaced through the single import above.

| Type | Role in the flow | Where it comes from |
| --- | --- | --- |
| `SubscriptionService` | The app-facing entry point you call | `subscription_service.dart` |
| `SubscriptionStorePort` | The store contract the service talks to | `subscription_store.dart` |
| `InMemorySubscriptionStore` | The default, scriptable store you run against | `in_memory_subscription_store.dart` |
| `Product` | A catalog item you can buy | `product.dart` |
| `PurchaseRequest` / `StorePurchase` | The purchase you send / the result you get back | `subscription_store.dart` |
| `Entitlement` / `EntitlementSnapshot` | The derived access you read | `entitlement.dart`, `entitlement_snapshot.dart` |

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L5-L55), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L5-L33)

## The Four-Step Mental Model

Every subscription app built on this package follows the same four moves. The service is the hub: it forwards the catalog and purchase calls to the store, then **maps the store's transaction into a domain entitlement** and re-derives that entitlement's state against the clock whenever you ask. The diagram below is the entire lifecycle you will implement — read it top to bottom.

```mermaid
flowchart TD
    A[Create SubscriptionService] --> B[products: load catalog]
    B --> C[purchase: PurchaseRequest]
    C --> D{Store outcome}
    D -->|purchased / restored| E[Entitlement: active]
    D -->|pending| F[Entitlement: pending]
    D -->|typed error| G[SubscriptionException raised]
    E --> H[finishPurchase: acknowledge]
    H --> I[hasEntitlement / snapshotFor]
    F --> I
    I --> J{Clock derivation}
    J -->|before expiresAt| K[active]
    J -->|within grace window| L[gracePeriod]
    J -->|past grace| M[expired]
```

The key insight for a beginner is that **the entitlement is granted the moment `purchase` returns**, not when you call `finishPurchase`. Finishing only acknowledges the transaction so the store stops reminding you; the state you gate on is always re-derived from the entitlement's `expiresAt` and the injected clock. This separation is why the same code path works for one-time products, subscriptions, and restores.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L46-L91), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L173-L190)

## Step 1 — Create the Service

Construct `SubscriptionService` with no arguments and it wires itself to a fresh `InMemorySubscriptionStore` and the system clock (`DateTime.now().millisecondsSinceEpoch`). Both the store and the clock are injectable, which is exactly what makes the flow trivial to test later — you can hand in a scripted store and a fixed `now` function. For your first run, the defaults are all you need.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38)

```dart
final subs = SubscriptionService();
```

If you prefer to seed a catalog up front (recommended, since a purchase against an unknown product throws), construct the store first and pass it in. The store's constructor takes a `List<Product>` and indexes it by `storeId`, so the objects you seed are the exact ones `products(...)` will later return.

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L29-L33), [example/lib/main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L17-L43)

```dart
final store = InMemorySubscriptionStore(products: [
  Product(
    id: 'pro-monthly',
    storeId: 'pro.monthly',
    title: 'Pro — monthly',
    description: 'Everything, billed monthly.',
    priceMicros: 4990000,
    currency: 'USD',
    period: '1 month',
  ),
]);
final subs = SubscriptionService(store: store);
```

## Step 2 — Load the Catalog

Call `products(...)` with the store ids you care about; it returns a `Future<List<Product>>` containing only the ids the store actually knows. Unknown ids are simply absent from the result rather than raising — the example deliberately passes a `'missing.product'` alongside two real ids and receives just the two matches. This makes the catalog call safe to run with a mixed list.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L42-L44), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L50-L56), [example/lib/main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L92-L100)

```dart
final products = await subs.products(['pro.monthly', 'missing.product']);
// products.map((p) => p.storeId) == ['pro.monthly']
```

Each returned `Product` carries the fields you render on a store shelf: a stable `id`, the `storeId` you pass to the store, a display `title` and `description`, the `priceMicros` (one millionth of a currency unit, so `4990000` is `4.99`), the `currency`, and the billing `period`.

Sources: [product.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/product/product.dart#L9-L19)

## Step 3 — Make a Purchase

Build a `PurchaseRequest` with the product's `storeId` and, crucially, the `appAccountUserId` of the signed-in user. Call `purchase(...)`; it returns a `Future<StorePurchase>` describing the transaction. The moment this resolves, the service has already created an `Entitlement` and attributed it to your `appAccountUserId` — if you omit that id, the entitlement falls back to the transaction id as its owner.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L5-L20), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L46-L74)

```dart
final purchase = await subs.purchase(PurchaseRequest(
  productId: 'pro.monthly',
  appAccountUserId: userId,
));
// purchase.state == PurchaseState.purchased
```

The returned `StorePurchase` is your receipt-in-hand: it exposes `transactionId`, `productId`, the `state` outcome, `purchasedAt` and optional `expiresAt` (epoch milliseconds), a `pendingFinish` flag, and a raw `receipt` for server validation. With the default in-memory store the outcome is `purchased`, which the service maps to an **active** entitlement; a pending outcome would instead park as `pending` and never gate.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L22-L55), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L171)

## Step 4 — Finish the Purchase

Once you have validated the purchase server-side (or immediately, for the in-memory demo), call `finishPurchase(purchase)`. This acknowledges the transaction on the store and is **idempotent** — the in-memory store records each transaction id only once, so calling it twice is harmless. Finishing does not change the entitlement's state; it only stops the store from re-surfacing the transaction.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L76-L78), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L77-L82), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L50-L62)

```dart
await subs.finishPurchase(purchase);
await subs.finishPurchase(purchase); // still acknowledged exactly once
```

## Step 5 — Read the Entitlement

To gate a feature, call `hasEntitlement(userId, productId)`; it returns `true` only when that user holds an **active** or **gracePeriod** entitlement for the product. To drive a paywall screen or telemetry, call `snapshotFor(userId)` for a full `EntitlementSnapshot` whose `activeProductIds` extension gives you the set of currently-unlocked product ids in one line. Both accept an optional `gracePeriod` (default three days) that controls how long past `expiresAt` access is retained.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L109-L143), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L207-L216)

```dart
final hasPro = await subs.hasEntitlement(userId, 'pro.monthly');
final snapshot = await subs.snapshotFor(userId);
final unlocked = snapshot.activeProductIds; // {'pro.monthly'}
```

The state you read is never stored raw — it is **re-derived against the clock** every time. Before `expiresAt` the entitlement is `active`; within the grace window after expiry it is `gracePeriod`; past that it is `expired`. A `revoked` entitlement is preserved verbatim and never re-activated by clock math, so a refund can never silently re-unlock a feature.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L95-L107), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L173-L190)

## A Complete Copy-Paste Example

The snippet below is the entire journey in one file — seed a catalog, load it, purchase, finish, and read the gate. It is a distilled version of the integration test that ships with the package, so you can paste it into any Dart entry point and run it as-is.

Sources: [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L31-L62), [README.md](packages/zuraffa_subscriptions/README.md#L7-L20)

```dart
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

Future<void> main() async {
  final store = InMemorySubscriptionStore(products: [
    Product(
      id: 'pro-monthly',
      storeId: 'pro.monthly',
      title: 'Pro — monthly',
      description: 'Everything, billed monthly.',
      priceMicros: 4990000,
      currency: 'USD',
      period: '1 month',
    ),
  ]);
  final subs = SubscriptionService(store: store);
  const userId = 'u-1';

  final products = await subs.products(['pro.monthly']);      // 1. catalog
  final purchase = await subs.purchase(PurchaseRequest(        // 2. purchase
    productId: 'pro.monthly',
    appAccountUserId: userId,
  ));
  await subs.finishPurchase(purchase);                        // 3. finish

  final hasPro = await subs.hasEntitlement(userId, 'pro.monthly'); // 4. gate
  final snapshot = await subs.snapshotFor(userId);
  print('hasPro=$hasPro unlocked=${snapshot.activeProductIds}');
  // hasPro=true unlocked={pro.monthly}
}
```

If you would rather see this wired to buttons and a live UI, the bundled Flutter example runs the identical sequence on Android, iOS, and macOS, adding a "simulate store error" button that arms a typed `SubscriptionException` and surfaces it verbatim in an error banner.

Sources: [example/lib/main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L111-L166)

## API Quick Reference

The five methods below are the complete surface a beginner touches. All are `async` and return `Future`s; the store port they delegate to is the same four-method contract a real StoreKit 2 or Play Billing adapter would implement.

| Call | Returns | What it does |
| --- | --- | --- |
| `products(List<String> ids)` | `Future<List<Product>>` | Loads catalog items; unknown ids are absent |
| `purchase(PurchaseRequest)` | `Future<StorePurchase>` | Launches purchase and grants the entitlement |
| `finishPurchase(StorePurchase)` | `Future<void>` | Acknowledges the transaction (idempotent) |
| `restoreFor(String userId)` | `Future<List<StorePurchase>>` | Re-grants entitlements from prior purchases |
| `hasEntitlement(userId, productId)` | `Future<bool>` | True when active or in grace |
| `snapshotFor(userId)` | `Future<EntitlementSnapshot>` | Full derived state for UI/telemetry |

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L42-L143), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L110)

## How a Purchase Becomes an Entitlement

You do not configure this mapping — the service applies it for you — but knowing the table demystifies what `purchase` returns. Each `PurchaseState` lands in a defensible `EntitlementState`, and only `active` and `gracePeriod` ever pass a gate check.

| Store outcome (`PurchaseState`) | Entitlement state | Gates features? |
| --- | --- | --- |
| `purchased` / `restored` | `active` | Yes |
| `pending` | `pending` | No |
| `expired` | `expired` | No |
| `revoked` | `revoked` (preserved) | No |
| `cancelled` / `failed` | `pending` | No |

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L171), [purchase_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/purchase_state.dart#L1-L9), [entitlement_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/entitlement_state.dart#L4-L11)

## Troubleshooting

| Symptom | Cause | Fix |
| --- | --- | --- |
| `SubscriptionException` with code `product_unavailable` | The `productId` is not in the store catalog | Seed the product or use a known `storeId` |
| `purchase` succeeds but `hasEntitlement` is `false` | You passed a different `appAccountUserId` (or none) than the one you query | Attribute and query with the same user id |
| Entitlement reads `expired` unexpectedly | The clock is past `expiresAt` plus the grace window | Widen `gracePeriod` or inject a fixed `now` in tests |
| A `cancelled` error grants nothing | Typed errors are failure outcomes and map to non-gating states | Handle the error; do not expect access |

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L58-L71), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L92), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L109-L126)

## Where to Go Next

You now have a working purchase-to-entitlement loop. To go deeper, follow the catalog in order: [What This Monorepo Delivers and Why It Matters](1-what-this-monorepo-delivers-and-why-it-matters) frames the bigger picture, then [Repo Layout: Package, Specs, Scripts and Agent Tooling](3-repo-layout-package-specs-scripts-and-agent-tooling) shows where everything lives. To run and verify what you just wrote, continue to [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite) and [Running the Flutter Example App on Android, iOS and macOS](5-running-the-flutter-example-app-on-android-ios-and-macos). When you are ready for the full contract behind these calls, read [Anatomy of the Subscription Service API](11-anatomy-of-the-subscription-service-api) and [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states).