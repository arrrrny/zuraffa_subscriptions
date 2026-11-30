Every purchase flow eventually fails: a user taps Cancel, a product is missing from a region's catalog, or the network drops mid-transaction. Rather than letting these failures leak as opaque strings or generic Dart exceptions, this package funnels all store-side failures through a single typed error — `SubscriptionException` — carrying a **stable machine code** that never changes across releases. This page explains what that taxonomy is, why the codes are stable, how a raised error differs from a returned pending outcome, and how to catch and branch on these errors in your own app. It is written for developers who have already seen the [Subscription Service API](11-anatomy-of-the-subscription-service-api) and now want to handle failure paths correctly.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L92), [README.md](packages/zuraffa_subscriptions/README.md#L29)

## The Shape of a Typed Error

The entire taxonomy is one class, `SubscriptionException`, declared right beside the store port it protects. It implements Dart's `Exception` interface and holds exactly two fields: a `code` (the machine-readable reason, explicitly documented as *stable across releases*) and a `message` (a human-readable description). The constructor is `const`, so error instances can be created as compile-time constants, and a `toString()` override renders them as `SubscriptionException(<code>): <message>` for logs. What makes this a *taxonomy* rather than a single error type is the set of named factory constructors — each one pins a specific `code` string, so callers never hand-type a code and risk a typo.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L92)

The diagram below shows the single error type fanning out into its four named failure reasons, each anchored to a fixed code literal.

```mermaid
classDiagram
    class SubscriptionException {
        +String code
        +String message
        +toString() String
    }
    class cancelled {
        code = "cancelled"
    }
    class productUnavailable {
        code = "product_unavailable"
    }
    class storeUnavailable {
        code = "store_unavailable"
    }
    class pending {
        code = "pending"
    }
    SubscriptionException <|-- cancelled
    SubscriptionException <|-- productUnavailable
    SubscriptionException <|-- storeUnavailable
    SubscriptionException <|-- pending
```

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L67-L88)

## The Four Stable Codes

Each factory constructor fixes one code string. Because these strings are the contract your error handling branches on, treat them as an enum-like vocabulary — compare against the literal, and never assume a code that is not in this table exists.

| Factory constructor | Stable `code` | Meaning | Carries extra data |
| --- | --- | --- | --- |
| `SubscriptionException.cancelled()` | `cancelled` | The user dismissed the purchase sheet. | No |
| `SubscriptionException.productUnavailable(productId)` | `product_unavailable` | The product is not available in this store/region. | Yes — the offending `productId` is interpolated into the message. |
| `SubscriptionException.storeUnavailable(detail)` | `store_unavailable` | The store is unreachable. | Yes — a `detail` string is appended to the message. |
| `SubscriptionException.pending()` | `pending` | The purchase is pending approval / payment retry and will complete later. | No |

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L67-L88)

The stability guarantee is not merely aspirational — it is pinned by the behavioral contract, which states that store failures *MUST* surface as this exact taxonomy (`cancelled`, `product_unavailable`, `store_unavailable`, `pending`) with stable machine codes. The public API surface even declares the accessor as `SubscriptionException.code() -> String`, formalizing the code as the stable, queryable handle.

Sources: [spec.md](specs/001-subscription-port/spec.md#L116-L122), [spec.md](specs/001-subscription-port/spec.md#L148)

## Raised Errors Versus Returned Pending Outcomes

A subtle but critical distinction governs the boundary between the store and the domain: a **raised** typed error and a **returned** `StorePurchase` with `state: pending` are two entirely different things, and the service treats them differently. When an adapter *raises* a `SubscriptionException`, the error propagates straight through `SubscriptionService.purchase` — no entitlement is created, because the exception unwinds before the mapping step runs. This satisfies the rule that a raised typed error MUST grant no entitlement.

By contrast, when an adapter *returns* a store outcome whose `state` is `pending` (or `cancelled`/`failed`), the service does not throw; it maps that outcome into a domain entitlement parked in `EntitlementState.pending`, which never gates access and is never clock-activated. The service's own mapping comment spells out this design: cancelled and failed are *failure outcomes*, and adapters *SHOULD* raise typed errors instead of returning them — but if one is returned, it safely parks as pending.

Sources: [spec.md](specs/001-subscription-port/spec.md#L116-L122), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L171)

```mermaid
flowchart TD
    A[Store outcome] --> B{Raised SubscriptionException?}
    B -- Yes --> C[Propagates through service]
    C --> D[No entitlement granted]
    B -- No, returned StorePurchase] --> E{state == pending / cancelled / failed?}
    E -- Yes --> F[Park as EntitlementState.pending]
    F --> G[Never gates, never clock-activated]
    E -- No --> H[Map to active / expired / revoked]
```

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L171), [purchase_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/purchase_state.dart#L1-L9)

## How the Reference Store Produces Errors

The in-memory store — the package's test seam and reference adapter — is where you can watch the taxonomy in action. It produces typed errors two ways. First, catalog gating: if you call `purchase` for a `productId` absent from the catalog, it immediately throws `SubscriptionException.productUnavailable(request.productId)`. Second, exactly-once scripting: `setNextError(exception)` arms the next purchase to throw that exception, and the scripted outcome is consumed by exactly one call before the default outcome stands again. This lets a test drive the full taxonomy deterministically.

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L40-L71)

The store's `nextOutcome` field is deliberately typed as `Object` (holding either a `StorePurchase` or a `SubscriptionException`), which is the mechanism that lets a single scripting slot represent either a successful result or a failure. When the consumed outcome is a `SubscriptionException`, it is re-thrown verbatim, preserving its code unchanged as it travels from the store port up through the service.

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L13-L15), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L63-L67)

## Catching and Branching on Codes

Because the code is a stable string, your UI can branch on it without importing internal enums. The example app demonstrates the canonical pattern: wrap each service call in a `try` / `on SubscriptionException catch (error)` block and surface `'${error.code}: ${error.message}'` in a banner. This keeps the machine code available for telemetry or conditional UI while still showing a human-friendly message. The example even arms a `store_unavailable` error directly via `setNextError` to demonstrate the verbatim banner.

Sources: [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L92-L135), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L152-L165)

```dart
try {
  final purchase = await subs.purchase(
    PurchaseRequest(productId: product.storeId, appAccountUserId: userId),
  );
  // success path …
} on SubscriptionException catch (error) {
  // branch on error.code ('cancelled', 'product_unavailable', …)
  setState(() => _error = '${error.code}: ${error.message}');
}
```

Sources: [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L111-L126)

## How the Taxonomy Is Verified

The stability of these codes is not left to chance — it is asserted in tests that check the exact code string. The shipped suite verifies that an unknown product raises `product_unavailable` and that a scripted cancellation raises `cancelled` with no entitlement granted. The generated TDD subject for behavior U7 walks the entire taxonomy, asserting each code (`product_unavailable`, `cancelled`, `store_unavailable`, `pending`) in turn and confirming that the raised errors granted nothing, before separately proving that a *returned* pending outcome parks as a non-gating `EntitlementState.pending`. Behavior U11 confirms the store-level catalog gate and exactly-once error scripting.

Sources: [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L64-L95), [u7_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u7_subject.dart#L37-L96), [u11_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u11_subject.dart#L31-L62)

| Verification layer | What it pins | File |
| --- | --- | --- |
| Shipped suite | `product_unavailable` and `cancelled` codes; no entitlement on error | `subscription_test.dart` |
| U7 subject | All four codes stable; raised errors grant nothing; returned pending never gates | `u7_subject.dart` |
| U11 subject | Catalog gate raises `product_unavailable`; error scripting consumed exactly once | `u11_subject.dart` |

Sources: [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L64-L95), [u7_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u7_subject.dart#L46-L96), [u11_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u11_subject.dart#L34-L62)

## Where to Go Next

Now that you can recognize and branch on every typed error, continue building your mental model of the surrounding contracts. Read [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states) to see the full state-mapping table that decides what a *returned* (non-raised) outcome becomes, then move to [Attribution, Restoration and Idempotent Finishing](14-attribution-restoration-and-idempotent-finishing) to understand how errors interact with restore and finish. If you are writing your own adapter, [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling) shows how to raise this exact taxonomy from a real store SDK.