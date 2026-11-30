Time is the one input a subscription service cannot trust to stand still. A purchase that reads `active` today must read `expired` tomorrow without any store round-trip, and a transaction the store clawed back must stay `revoked` forever regardless of how the clock advances. This page dissects the deterministic state machine that `SubscriptionService` runs on every read: the injectable clock, the three time-derived states (`active`, `gracePeriod`, `expired`), the two escape hatches that bypass clock math entirely (a `null` expiry and a `revoked` entitlement), and the boundary conditions — inclusive versus exclusive — that the TDD subjects pin down to the millisecond.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L93-L107), [spec.md](specs/001-subscription-port/spec.md#L104-L115)

## The Injectable Clock as the Single Time Source

All expiry arithmetic flows from one seam: `int Function() now`, defaulting to `DateTime.now().millisecondsSinceEpoch` but injectable so tests can drive the clock forward deterministically. Every derivation captures the clock **once** per read via `final stamp = now()`, then threads that single integer through the entire batch — no entitlement in a single `entitlementsFor` call can observe a different "now" than its siblings, which keeps a snapshot internally consistent even if real wall-clock time ticks mid-computation. The clock is epoch milliseconds throughout, matching the `int` fields (`grantedAt`, `expiresAt`, `generatedAt`) on the domain entities, so no timezone or `DateTime` conversion ever enters the math.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L30-L38), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L102-L106), [entitlement.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.dart#L16-L18)

## The Derivation Ladder: Five Ordered Gates

`_deriveState` is a short-circuit ladder evaluated top to bottom; the first matching guard wins, and order is semantically load-bearing. The diagram below encodes the exact sequence, including the two guards that return the entitlement **untouched** before any comparison against `expiresAt` occurs.

```mermaid
flowchart TD
    A([Entitlement + stamp + gracePeriod]) --> B{state == revoked?}
    B -- yes --> R([return verbatim])
    B -- no --> C{expiresAt == null?}
    C -- yes --> N([return stored state])
    C -- no --> D{stamp < expiresAt?}
    D -- yes --> ACT([active])
    D -- no --> E{stamp < expiresAt + grace?}
    E -- yes --> GR([gracePeriod])
    E -- no --> EXP([expired])
```

The first two gates are **invariants**: a `revoked` entitlement short-circuits before the clock is ever consulted, and a `null` expiry returns the stored state so a perpetual or pending entitlement is never time-derived. Only when both invariants are passed does the ladder reach the three-way time split, where the active branch is `stamp < expiresAt` (strictly before), the grace branch is the half-open interval `[expiresAt, expiresAt + gracePeriod)`, and everything at or beyond `expiresAt + gracePeriod` collapses to `expired`.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L173-L190), [spec.md](specs/001-subscription-port/spec.md#L104-L110)

## Boundary Semantics: Inclusive Expiry, Half-Open Grace

The comparison operators are the contract, and the U5 subject asserts each edge explicitly. At `stamp == expiresAt` the entitlement is **already** `gracePeriod` — expiry is inclusive, the grace window opens the instant the subscription lapses. The window stays open through `expiresAt + gracePeriod - 1` and closes at exactly `expiresAt + gracePeriod`, where the state flips to `expired`. The table below is the truth table the subject verifies against a `expiresAt = 10_000` entitlement under the default three-day window.

| Clock reading (`stamp`) | Guard matched | Derived state | Boundary |
|---|---|---|---|
| `1000` (well before) | `stamp < expiresAt` | `active` | strictly before |
| `9999` | `stamp < expiresAt` | `active` | one ms before expiry |
| `10000` (`== expiresAt`) | `stamp < expiresAt + grace` | `gracePeriod` | grace opens, inclusive |
| `10000 + 3d − 1` | `stamp < expiresAt + grace` | `gracePeriod` | last ms inside window |
| `10000 + 3d` | fallthrough | `expired` | window closed, inclusive |

A caller-supplied `gracePeriod` shifts only the upper bound; passing `Duration.zero` collapses the grace branch so that `stamp == expiresAt` derives `expired` immediately, which the subject confirms as a distinct case. The default window is three days, and callers MAY override it per call.

Sources: [u5_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u5_subject.dart#L60-L92), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L98-L107)

## The Null-Expiry Escape Hatch

An entitlement whose `expiresAt` is `null` is never clock-derived — the second guard returns it verbatim, so its stored state stands forever. This is what lets a perpetual grant (or a `pending` purchase that never activated) survive arbitrary clock advancement without decaying into `expired`. The U5 subject proves this by scripting a purchase with no `expiresAt`, advancing the clock 400 days past the other entitlement's expiry, and asserting the null-expiry entitlement still reads `active`. The same principle underlies FR-007's rule that a `pending` outcome is never clock-activated: with a null expiry, pending simply stays pending.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L181-L182), [u5_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u5_subject.dart#L94-L113), [spec.md](specs/001-subscription-port/spec.md#L120-L122)

## The Revoked Invariant

Revocation is the one state the clock is forbidden to touch. The very first guard in `_deriveState` returns a `revoked` entitlement unchanged, before `expiresAt` is even read — a refunded or charged-back transaction can never be re-activated by time math nor downgraded to `expired`. The U6 subject encodes this as a two-part assertion: a `revoked` store outcome maps to `EntitlementState.revoked`, and after the clock is advanced 400 days past its `expiresAt` the state is **still** `revoked`. Because `revoked` is neither `active` nor `gracePeriod`, it is excluded from both `hasEntitlement` (the gate stays shut) and the snapshot's `activeProductIds` (which the subject asserts is empty). This is the asymmetry that makes the state machine safe: time can only ever move a non-revoked entitlement toward *less* access, never restore what a store revoked.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L178-L180), [u6_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u6_subject.dart#L49-L71), [spec.md](specs/001-subscription-port/spec.md#L111-L115)

## How Derivation Feeds the Gate and the Snapshot

Derivation is not a terminal computation — it is the shared substrate beneath every read path. `entitlementsFor` maps the stored map through `_deriveState` with a single captured `stamp`; `hasEntitlement` filters that derived list for a matching `productId` in `active` or `gracePeriod`; and `snapshotFor` stamps `generatedAt` from the same clock and exposes `activeProductIds` as the deduplicated set of product ids whose derived state is `active` or `gracePeriod`. The class diagram below shows the dependency direction: the read methods depend on derivation, and the snapshot extension depends only on the derived `state` field.

```mermaid
classDiagram
    class SubscriptionService {
        +int Function() now
        +entitlementsFor(userId, gracePeriod) List~Entitlement~
        +hasEntitlement(userId, productId, gracePeriod) bool
        +snapshotFor(userId, gracePeriod) EntitlementSnapshot
        -_deriveState(e, stamp, gracePeriod) Entitlement
    }
    class Entitlement {
        +EntitlementState state
        +int? expiresAt
    }
    class EntitlementSnapshot {
        +int generatedAt
        +List~Entitlement~ entitlements
    }
    class EntitlementSnapshotActive {
        <<extension>>
        +activeProductIds Set~String~
    }
    SubscriptionService ..> Entitlement : derives state
    SubscriptionService ..> EntitlementSnapshot : stamps generatedAt
    EntitlementSnapshotActive ..> EntitlementSnapshot : extends
```

Because a single `stamp` threads through the whole batch, the snapshot's `generatedAt`, its per-entitlement states, and its `activeProductIds` are all mutually consistent — the U8 subject verifies this by placing one product before expiry, one inside its grace window, and one expired, then asserting the snapshot's `activeProductIds` contains exactly the active and grace ids, deduplicated.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L109-L143), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L207-L216), [u8_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u8_subject.dart#L61-L75)

## Where to Go Next

The derivation ladder consumes the state that mapping produces — to see how a raw `PurchaseState` becomes the stored `EntitlementState` that derivation then re-checks against the clock, read [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states). For how `activeProductIds` and derived states drive UI and telemetry gating, continue to [Snapshots and Feature Gating for UI and Telemetry](15-snapshots-and-feature-gating-for-ui-and-telemetry). The behavioral contract behind every boundary asserted here is formalized in [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids).