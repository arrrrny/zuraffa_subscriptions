# zuraffa_subscriptions

In-app purchases and subscriptions for the Zuraffa ecosystem.

## Usage

```dart
final subs = SubscriptionService();

// Fetch the catalog, launch a purchase, acknowledge it:
final products = await subs.products([pro.monthly]);
final purchase = await subs.purchase(PurchaseRequest(
    productId: pro.monthly, appAccountUserId: userId));
await subs.finishPurchase(purchase);

// Gate features on derived entitlement state:
final hasPro = await subs.hasEntitlement(userId, pro.monthly);
final snapshot = await subs.snapshotFor(userId); // for UI/telemetry
```

## Design

- **SubscriptionStorePort** — products / purchase / restore / finishPurchase; StoreKit 2 and Play Billing adapters implement it as federated siblings.
- **SubscriptionService** — maps store transactions into domain entitlements and re-derives state against the clock: active → gracePeriod → expired (configurable grace window, revoked preserved).
- **InMemorySubscriptionStore** — fully scriptable default store (catalog, next-outcome scripting, owned purchases, finish log).
- Entities via the zfa CLI (Zorphy): Product, Purchase, Entitlement, EntitlementSnapshot + EntitlementState/PurchaseState enums.
- Typed SubscriptionException taxonomy (cancelled / product_unavailable / store_unavailable / pending).
