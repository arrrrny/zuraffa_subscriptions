# zuraffa_subscriptions Example

Pub.dev-compliant, offline, self-verifying Flutter example for
`zuraffa_subscriptions` covering **14 / 14** primary symbols and all **24**
Zorphy companion surfaces (`Entitlement`, `EntitlementSnapshot`, `Product`,
`Purchase`).

## Run & Verify

```bash
cd packages/zuraffa_subscriptions/example
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test --concurrency=2 test/widget_test.dart test/example_verification_test.dart
```

## Feature × Public Surface × Assertion Matrix

| ID | Feature Area | Public Surface | Core Assertions | Status |
| -- | ------------ | -------------- | --------------- | ------ |
| REQ-01 | Catalog & store port seam | `Product`, `InMemorySubscriptionStore`, `SubscriptionStorePort` (+ companions) | Unknown IDs absent, empty query returns empty, wire/copyWith/Patch/MockData/Lenses round-trip | PASS |
| REQ-02 | Purchase lifecycle & `PurchaseState` | `PurchaseRequest`, `StorePurchase`, `Purchase`, `PurchaseState` (+ companions) | Exhaustive switch over all 7 states, idempotent `finishPurchase`, nullable clear & Patch/MockData/Lenses | PASS |
| REQ-03 | Entitlements & `EntitlementSnapshotActive` | `Entitlement`, `EntitlementState`, `EntitlementSnapshot`, `EntitlementSnapshotActive` (+ companions) | Exhaustive switch over all 6 states, `activeProductIds` filters active/grace only, wire/Patch/MockData/Lenses | PASS |
| REQ-04 | `SubscriptionService` end-to-end | `SubscriptionService` | Catalog → purchase → finish → snapshot → user isolation → post-expiry check | PASS |
| REQ-05 | `SubscriptionsModule` lifecycle | `SubscriptionsModule` | Injected port, `service` guard before start, idempotent `stop()`, restart | PASS |
| REQ-06 | Typed `SubscriptionException` | `SubscriptionException` | `toAppFailure()` mapping across all factories, one-shot `setNextError` clears on retry | PASS |

## Known Gaps & Workarounds

None.
