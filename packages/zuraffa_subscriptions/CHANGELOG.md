# Changelog

## 1.0.0

- **First published release** of the typed in-app purchases and
  subscriptions layer for the Zuraffa ecosystem.
- **SubscriptionStorePort** — products / purchase / restore /
  finishPurchase; StoreKit 2 and Play Billing adapters implement it as
  federated siblings.
- **SubscriptionService** — maps store transactions into domain
  entitlements and re-derives state against the clock: active →
  gracePeriod → expired (configurable grace window, revoked preserved
  verbatim). Purchases attribute to the request's `appAccountUserId`
  (transaction-id fallback), so the purchase → `hasEntitlement` flow
  holds end to end.
- **Lifecycle outcome mapping** — every `PurchaseState` lands in a
  defensible `EntitlementState`: purchased/restored → active, pending →
  pending (never gates), expired → expired, revoked → revoked (refunds
  never keep features unlocked).
- **InMemorySubscriptionStore** — fully scriptable default store
  (catalog gating, exactly-once outcome scripting, restore accumulation,
  idempotent finish log) and the certified mock seam (`EntitlementMock`).
- Typed `SubscriptionException` taxonomy (cancelled /
  product_unavailable / store_unavailable / pending) with stable machine
  codes; a raised error grants nothing.
- The full behavioral contract is pinned by
  `specs/001-subscription-port/` (12 behaviors, engine green) with a
  rating-A mutation audit over the production surface.
