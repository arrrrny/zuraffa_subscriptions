Three concerns sit between a store transaction and a durable entitlement: **who owns it** (attribution), **how it comes back** (restoration), and **how it is closed out** (idempotent finishing). This page documents how `SubscriptionService` implements all three, how the in-memory reference adapter upholds the same contract at the port level, and which behaviors pin each guarantee. It assumes you already know the [Store Port Contract](8-the-store-port-contract-products-purchase-restore-finish) and the [Domain Model](9-domain-model-product-purchase-entitlement-snapshot-and-the-state-enums); state-derivation math is covered separately in [Clock Derivation](13-clock-derivation-active-grace-window-expiry-and-the-revoked-invariant).

## The Purchase-to-Durable Loop

Attribution, restoration and finishing are not three independent features — they are one closed loop. A purchase attributes an entitlement to an account, finishing acknowledges the store transaction so the store stops reminding, and restoration re-enters the same attribution path at a later time (new device, reinstall, new app version) without duplicating or mis-owning anything.

```mermaid
sequenceDiagram
    participant App
    participant Svc as SubscriptionService
    participant Store as SubscriptionStorePort
    participant Map as _entitlements

    App->>Store: purchase(PurchaseRequest{productId, appAccountUserId})
    Store-->>Svc: StorePurchase{transactionId, state}
    Svc->>Svc: correct empty productId
    Svc->>Map: ent-<transactionId> = Entitlement(userId = appAccountUserId ?? transactionId)
    Svc-->>App: StorePurchase
    App->>Store: finishPurchase(transactionId)
    Note over Store: logged once, ever
    App->>Store: restore() [later, other device]
    Store-->>Svc: List<StorePurchase> (unmodifiable)
    Svc->>Map: one ent-<transactionId> per restored purchase, owned by passed userId
    Svc-->>App: List<StorePurchase>
```

The critical structural property is that **attribution is service-side, not store-side**. The port's `restore()` takes no user argument at all, so the store never knows who the app account is; the service stamps ownership onto every entitlement it (re)grants. Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L94-L110), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L82-L91)

## Attribution: The App Account Is the Contract

Attribution happens in exactly one place: `_mapToEntitlement`, which resolves the entitlement's `userId` as `userId ?? purchase.transactionId`. For purchases, the `userId` argument is the request's `appAccountUserId`; for restores, it is the `userId` passed to `restoreFor`. An anonymous purchase — no `appAccountUserId` — falls back to the transaction id, which is stable and unique, so the entitlement is still addressable and still gated correctly, just under a synthetic owner. This is the mechanism that makes the README's advertised `purchase` → `hasEntitlement(userId, productId)` flow hold end to end, and it is the reason the field is documented on the request as being for "fraud checks / receipt attribution" rather than as a mere passthrough. Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L171), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L5-L20), [spec.md](specs/001-subscription-port/spec.md#L87-L95)

Attribution is also where the service defensively repairs a malformed adapter. If a store returns a `StorePurchase` with an empty `productId` — a placeholder some platform transports emit — the service rebuilds the purchase with the request's `productId` before mapping, so the entitlement never carries an empty product identifier. Every other field of the store outcome is authoritative and copied verbatim; only the product id is overridden. Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L51-L74)

| Input | Owner of the granted entitlement | Product id used | Pinned by |
|---|---|---|---|
| `appAccountUserId: 'u-1'` | `u-1` | store outcome's | U2, A1 |
| no `appAccountUserId` | the `transactionId` | store outcome's | U2 (AC-2) |
| store returns `productId: ''` | as above | the request's `productId` | U2 |
| `restoreFor(userId)` | the passed `userId`, for every restored purchase | store outcome's | U4 |

Sources: [u2_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u2_subject.dart#L31-L86), [spec.md](specs/001-subscription-port/spec.md#L36-L38)

Because `_entitlements` is keyed by `ent-<transactionId>` and `entitlementsFor` filters on `entitlement.userId == userId`, attribution and isolation are the same mechanism viewed from two directions: the key guarantees one entitlement per transaction, and the filter guarantees that user A's snapshot can never contain user B's products. Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L33-L34), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L98-L107)

## Restoration: Re-Entry Through the Same Map

`restoreFor(userId)` is deliberately thin: it awaits `store.restore()`, maps each returned purchase through the identical `_mapToEntitlement` path used by `purchase`, writes each result into the same map, and returns the store's list unchanged. There is no separate restore-specific mapping table, which is why a restored purchase and a freshly purchased one with the same `PurchaseState` land in the same `EntitlementState`. The practical consequence is that a store outcome already reported as `expired` at restore time reads `expired` immediately rather than `pending` — a distinction the spec calls out explicitly, because a lapsed subscription must not be parked in a state that could later be clock-activated. Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L82-L91), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L154-L162), [spec.md](specs/001-subscription-port/spec.md#L99-L103)

Restoration is naturally idempotent at the entitlement layer even though the store makes no such promise: re-running `restoreFor` for the same user regenerates the same `ent-<transactionId>` keys and overwrites the existing entries, so the user's entitlement set is unchanged rather than duplicated. The acceptance criterion pairs this with a second restore returning the same list, which the in-memory store satisfies by returning a fresh unmodifiable view of its accumulated owned purchases on every call. Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L73-L75), [spec.md](specs/001-subscription-port/spec.md#L77-L77)

| Restoration guarantee | Mechanism | Evidence |
|---|---|---|
| one entitlement per restored purchase | loop over `store.restore()` writing `ent-<transactionId>` | [u4_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u4_subject.dart#L56-L69) |
| all restored entitlements owned by the passed user | `userId` argument threaded into the mapper | [u4_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u4_subject.dart#L68-L68) |
| store-reported `expired` stays `expired` | shared `stateMapping`, no `pending` default for expired | [u4_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u4_subject.dart#L63-L67) |
| repeated restore does not duplicate | map keyed by transaction-derived id | [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L98-L119) |
| callers cannot mutate the store's list | `List.unmodifiable(ownedPurchases)` | [u11_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u11_subject.dart#L82-L97) |

## Idempotent Finishing at Two Layers

Finishing is idempotent by contract at both strata, and the two layers are complementary rather than redundant. At the service layer, `finishPurchase` is a pure delegation by transaction id — it accepts the whole `StorePurchase` for call-site ergonomics but forwards only `purchase.transactionId`, so the service holds no finish bookkeeping of its own. At the port layer, the in-memory reference adapter guards the log with a membership check before appending, which is what actually enforces "a transaction already finished is not finished again." Any real adapter must reproduce that guard, because StoreKit's `finish` and Play's `acknowledge` are the calls that stop the store from re-delivering or reminding about a transaction. Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L76-L78), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L77-L82), [spec.md](specs/001-subscription-port/spec.md#L96-L98)

Note what the service does *not* do: it never inspects `StorePurchase.pendingFinish` to auto-finish. The flag is carried on the model to tell the app whether the store still needs acknowledgement, and finishing stays an explicit app-driven step that happens after server-side receipt validation. This keeps the trust boundary intact — an entitlement is granted optimistically at purchase time, and acknowledgement is a separate, retry-safe decision. Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L39-L41), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L48-L50)

| Layer | Signature | Idempotency mechanism | Test |
|---|---|---|---|
| Service | `finishPurchase(StorePurchase) -> Future<void>` | delegates by `transactionId`, no local state | [u3_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u3_subject.dart#L46-L48) |
| Port (reference) | `finishPurchase(String) -> void` | `if (!finished.contains(id))` before append | [u11_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u11_subject.dart#L99-L102) |

## Contract Traceability

Every guarantee on this page traces to a functional requirement and an owning behavior, per the feature's traceability ledger.

| Requirement | Guarantee | Behavior | Automated |
|---|---|---|---|
| FR-002 | purchase maps to an immediately granted, attributed entitlement; placeholder product id corrected | U2 | yes |
| FR-003 | `finishPurchase` acknowledges by transaction id, idempotently | U3 | yes |
| FR-004 | `restoreFor` returns restored purchases and re-grants one attributed entitlement each; expired stays expired | U4 | yes |
| FR-011 | restore returns an unmodifiable accumulated view; finish log idempotent | U11 | yes |
| AC-1 | granted entitlement owned by the app account, gated for that user only | A1 | yes |

Sources: [traceability.md](specs/001-subscription-port/tdd/traceability.md#L25-L27), [traceability.md](specs/001-subscription-port/tdd/traceability.md#L34-L34)

## Adapter Obligations

If you are implementing a real store, these are the non-negotiables this page implies, restated as a checklist.

| Obligation | Rationale |
|---|---|
| `restore()` must return every owned purchase, including ones the store reports as `expired` or `revoked` | the service maps them honestly; filtering them out would silently re-grant nothing and lose lapsed history |
| `finishPurchase(transactionId)` must be safe to call repeatedly | the app retries after server validation; double-finish must not throw or double-log |
| return the real `productId`, or an empty string if genuinely unknown | empty is repaired from the request; a wrong non-empty id is not |
| raise typed `SubscriptionException` for cancelled / unavailable / pending, never a bare error | a raised error grants no entitlement, whereas a returned `pending` outcome parks as non-gating pending |
| set `pendingFinish` truthfully | the app uses it to decide when to acknowledge, and the service deliberately will not do so implicitly |

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L92), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L162)

## Where to Go Next

Continue with [Snapshots and Feature Gating for UI and Telemetry](15-snapshots-and-feature-gating-for-ui-and-telemetry) to see how attributed, restored and correctly-finished entitlements become the `activeProductIds` a UI gates on. For the failure side of the same loop, read [Typed Error Taxonomy and Stable Machine Codes](16-typed-error-taxonomy-and-stable-machine-codes). To see the reference adapter's full scripting surface — outcome consumption, catalog gating and owned-purchase seeding — go to [The Scriptable In-Memory Store as Test Seam and Reference Adapter](17-the-scriptable-in-memory-store-as-test-seam-and-reference-adapter), and when you are ready to implement the real thing, [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling).