A store adapter speaks in the vocabulary of transactions — a purchase that succeeded, one still awaiting parental approval, one the store clawed back through a refund. The domain, however, gates features on **entitlements** and their **states**. This page dissects the single, authoritative translation layer that bridges those two vocabularies: the `_mapToEntitlement` function inside `SubscriptionService`. It is the hinge on which every purchase and restore outcome turns into a grant, a park, or an honest denial, and it is deliberately the only place where `PurchaseState` becomes `EntitlementState`. Understanding it is prerequisite to reasoning about grace windows, revocation invariants, and feature gating, all of which consume its output.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L171)

## The Two Enums Being Bridged
The mapping is a total function from a seven-value source enum to a six-value target enum. `PurchaseState` enumerates the outcomes a store can report — `purchased`, `restored`, `cancelled`, `expired`, `pending`, `failed`, and `revoked` — while `EntitlementState` enumerates the states the domain recognizes — `active`, `expired`, `revoked`, `gracePeriod`, `pending`, and `billingRetry`. The asymmetry is intentional: the domain carries `gracePeriod` and `billingRetry`, which no store outcome produces directly (grace is derived later against the clock, and `billingRetry` is reserved with no producing path in v1), while the store carries `cancelled` and `failed`, which are failure signals the domain refuses to treat as grants. The mapping therefore is not a bijection; it is a projection that collapses failure outcomes into a safe holding state.

Sources: [purchase_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/purchase_state.dart#L1-L10), [entitlement_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/entitlement_state.dart#L4-L11)

## The Authoritative Mapping Table
The translation lives in a single `const` map declared inside `_mapToEntitlement`, with a `?? EntitlementState.pending` fallback that guarantees totality even if a new `PurchaseState` value is added without updating the map. The design principle is conservative: **anything not affirmatively a grant parks as `pending`, which never gates**. This means an unrecognized or failure outcome can never accidentally unlock a feature. The table below is the complete contract, cross-referenced to the behavioral requirements that pin each row.

| `PurchaseState` (store outcome) | `EntitlementState` (domain) | Semantics | Pinning requirement |
|---|---|---|
| `purchased` | `active` | Immediate grant on successful purchase | FR-002 |
| `restored` | `active` | Re-grant on restore of an owned purchase | FR-002 / FR-004 |
| `pending` | `pending` | Awaiting approval/retry; never gates | FR-007 |
| `expired` | `expired` | Honest expiry, never `pending` | FR-004 |
| `revoked` | `revoked` | Clawed back; preserved verbatim | FR-006 |
| `cancelled` | `pending` | Failure outcome parked safely | FR-007 |
| `failed` | `pending` | Failure outcome parked safely | FR-007 |
| *(any unmapped value)* | `pending` | Totality fallback | FR-007 |

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L154-L167), [spec.md](specs/001-subscription-port/spec.md#L87-L122)

The following diagram makes the projection explicit. Note how the two failure states (`cancelled`, `failed`) and the fallback all funnel into the single non-gating `pending` state, while `purchased` and `restored` converge on `active`, and `expired`/`revoked` pass through to their honest domain states.

```mermaid
flowchart TD
    subgraph Store["PurchaseState — store vocabulary"]
        P[purchased]
        R[restored]
        PEN[pending]
        EXP[expired]
        REV[revoked]
        CAN[cancelled]
        FAIL[failed]
    end
    subgraph Domain["EntitlementState — domain vocabulary"]
        A[active]
        GR[gracePeriod — clock-derived]
        EXPD[expired]
        REVD[revoked]
        PEND[pending — never gates]
        BR[billingRetry — reserved]
    end
    P --> A
    R --> A
    PEN --> PEND
    EXP --> EXPD
    REV --> REVD
    CAN --> PEND
    FAIL --> PEND
    Store -. unmapped fallback .-> PEND
    A -. clock derivation later .-> GR
```

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L154-L162)

## Where the Mapping Fires: Purchase and Restore
The map is invoked from exactly two call sites, both of which persist the resulting entitlement keyed by its id. In `purchase`, the service first awaits the store outcome, corrects a placeholder empty `productId` back to the request's `productId` (the request is the contract, not the adapter's stub), then maps and stores the entitlement before returning the `StorePurchase` so the caller can later `finishPurchase`. In `restoreFor`, the service iterates the store's restored purchases and re-grants one entitlement per purchase, all attributed to the passed `userId`. The distinction matters for the `expired` row: a restored purchase the store already reports as `expired` must land in `EntitlementState.expired` rather than being re-activated, and because both paths share `_mapToEntitlement`, that guarantee holds uniformly.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L51-L91)

## Identity and Attribution Fields Set During Mapping
Beyond the state, `_mapToEntitlement` fixes the entitlement's identity and ownership. The id is deterministically `ent-<transactionId>`, which makes re-granting idempotent — restoring the same purchase twice overwrites the same key rather than duplicating grants. Ownership resolves to the `userId` argument when supplied, falling back to the transaction id for anonymous purchases, satisfying the requirement that the request's `appAccountUserId` owns the entitlement when present. The `grantedAt` and `expiresAt` fields are copied straight from the store outcome's `purchasedAt` and `expiresAt`, carrying forward the raw clock anchors that derivation consumes downstream. A subtle but critical consequence: a `pending` outcome typically carries a null `expiresAt`, and a null expiry is never clock-derived, so a parked entitlement stays parked regardless of how the clock advances.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L163-L170), [spec.md](specs/001-subscription-port/spec.md#L87-L95)

## The Boundary Between Mapping and Derivation
The mapping is deliberately narrow: it assigns the *initial* state, and a separate `_deriveState` function re-derives `active`/`gracePeriod`/`expired` against the injectable clock at read time. The one inviolable rule at this boundary is that **`revoked` is preserved verbatim** — derivation returns a revoked entitlement untouched, so clock math can never re-activate or expire it. This is why `revoked` must be produced by the mapping (FR-006) rather than emerging from derivation: it is the only state that the clock is forbidden to touch. The relationship is layered: mapping establishes the honest baseline, and derivation may only *downgrade* time-sensitive states, never resurrect a clawed-back one. For the full clock semantics, see [Clock Derivation: Active, Grace Window, Expiry and the Revoked Invariant](13-clock-derivation-active-grace-window-expiry-and-the-revoked-invariant).

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L173-L190), [spec.md](specs/001-subscription-port/spec.md#L104-L115)

## Failure Outcomes and the Typed-Error Seam
The `cancelled` and `failed` rows encode a specific architectural stance: store *failures* are expected to surface as typed `SubscriptionException` instances (carrying stable machine codes like `cancelled`, `product_unavailable`, `store_unavailable`, `pending`) rather than as returned `StorePurchase` objects. When an adapter raises such an error, no entitlement is granted at all — the purchase call throws before `_mapToEntitlement` runs. The `pending` mapping row exists for the *successfully returned* pending outcome, a distinct case where the store resolves normally but signals that the transaction awaits completion. The test suite pins both halves of this contract: typed errors leave the entitlement set empty, while a returned `pending` outcome parks a non-gating entitlement whose null expiry is never clock-activated. This dual treatment — throw for failures, park for returned-pending — is the seam that keeps the gating surface honest.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L57-L92), [u7_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u7_subject.dart#L76-L96)

## Verification Anchors
The mapping is not merely documented; it is pinned by subject tests that assert the exact state transitions. U6 confirms that a `revoked` store outcome maps to `EntitlementState.revoked` and remains revoked even past expiry, while U7 confirms the pending-parks-and-never-gates behavior and that typed errors grant nothing. These subjects are the executable form of the mapping table above, and any change to the `const` map that violates a row will fail the corresponding subject.

Sources: [u6_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u6_subject.dart#L35-L63), [u7_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u7_subject.dart#L76-L96)

## Where to Go Next
With the outcome-to-state projection understood, the natural progression is to follow the state through time and out to consumers. Read [Clock Derivation: Active, Grace Window, Expiry and the Revoked Invariant](13-clock-derivation-active-grace-window-expiry-and-the-revoked-invariant) to see how `_deriveState` transforms the mapped baseline against the clock. Then continue to [Attribution, Restoration and Idempotent Finishing](14-attribution-restoration-and-idempotent-finishing) for the ownership and `ent-<transactionId>` idempotency mechanics, and [Snapshots and Feature Gating for UI and Telemetry](15-snapshots-and-feature-gating-for-ui-and-telemetry) to see how mapped states drive `hasEntitlement` and `activeProductIds`. For the error side of the seam, [Typed Error Taxonomy and Stable Machine Codes](16-typed-error-taxonomy-and-stable-machine-codes) details the `SubscriptionException` codes referenced above.