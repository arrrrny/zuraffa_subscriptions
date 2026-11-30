The domain layer of `zuraffa_subscriptions` is deliberately small: **four immutable entities** and **two state enums**, all declared as Zorphy specification classes and materialized into concrete Dart classes by code generation. This page dissects that model field by field — what each entity represents, how the two enums encode store outcomes versus gating decisions, how the pieces reference each other, and exactly what the generator gives you for free. Everything here is verifiable in `lib/src/domain/entities/`; behavioral semantics (clock derivation, mapping rules) are only summarized to the extent they explain the data, with deep dives deferred to the service-behavior pages.

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

## The Four Entities at a Glance

The public surface exports exactly four entity types plus the two enums, and nothing else from the entity tree — the barrel file is the authoritative list of what consumers may name. Each entity is authored as an `abstract class $`-prefixed Zorphy spec whose getters define the field set; the concrete class of the same name (without the `$`) lives in the generated `.zorphy.dart` part. **The `$` class is a declaration, not a runtime type** — you never instantiate it.

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

```mermaid
classDiagram
    class Product {
        +String id
        +String storeId
        +String title
        +String description
        +int priceMicros
        +String currency
        +String period
    }
    class Purchase {
        +String id
        +String productId
        +PurchaseState state
        +int purchasedAt
        +int expiresAt
        +String userId
    }
    class Entitlement {
        +String id
        +String userId
        +String productId
        +EntitlementState state
        +int grantedAt
        +int expiresAt
    }
    class EntitlementSnapshot {
        +String id
        +String userId
        +List~Entitlement~ entitlements
        +int generatedAt
    }
    class PurchaseState {
        <<enumeration>>
        purchased
        restored
        cancelled
        expired
        pending
        failed
        revoked
    }
    class EntitlementState {
        <<enumeration>>
        active
        expired
        revoked
        gracePeriod
        pending
        billingRetry
    }
    EntitlementSnapshot "1" o-- "0..*" Entitlement : contains
    Entitlement --> Product : productId
    Purchase --> Product : productId
    Purchase ..> PurchaseState : typed by
    Entitlement ..> EntitlementState : typed by
```

**Product** is the catalog metadata record: a stable internal `id`, the store-side `storeId` (the key the in-memory store indexes its catalog by), display strings, `priceMicros` (price in millionths of the currency unit, so `int` stays exact), an ISO-style `currency` code, and a `period` string describing the billing cadence. **Purchase** is the domain-side purchase record: it carries user attribution (`userId`) and a domain `id`, plus the store `productId`, a `PurchaseState`, the epoch-ms `purchasedAt`, and a nullable `expiresAt`. **Entitlement** is the gating unit — the thing `hasEntitlement` and feature gates actually consult — keyed by `id`, attributed to `userId`, scoped to `productId`, and stamped with `grantedAt` plus a nullable `expiresAt`. **EntitlementSnapshot** is a per-user aggregate: an id, the owning `userId`, the full `List<Entitlement>`, and a `generatedAt` clock stamp.

Sources: [product.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/product/product.dart#L9-L19), [purchase.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/purchase/purchase.dart#L10-L19), [entitlement.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.dart#L10-L19), [entitlement_snapshot.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement_snapshot/entitlement_snapshot.dart#L10-L17)

| Entity | Identity field | User attribution | Time fields | State field |
|---|---|---|---|---|
| `Product` | `id` (internal), `storeId` (store key) | none (catalog-wide) | none | none |
| `Purchase` | `id` | `userId` (required) | `purchasedAt`, `expiresAt?` | `PurchaseState` |
| `Entitlement` | `id` (`ent-<transactionId>` at runtime) | `userId` (required) | `grantedAt`, `expiresAt?` | `EntitlementState` |
| `EntitlementSnapshot` | `id` (`snapshot-<userId>` at runtime) | `userId` (required) | `generatedAt` | none (aggregates child states) |

## Field Semantics: Time, Money and Identity

Three conventions govern every field in the model, and they are uniform across all four entities. **First, all timestamps are `int` epoch milliseconds** — `purchasedAt`, `expiresAt`, `grantedAt`, and `generatedAt` — never `DateTime`, which keeps entities JSON-trivial and clock-injectable; the service's `now` function returns the same `int` domain. **Second, `expiresAt` is nullable and null means "never expires"**: the store port documents it as "Epoch-ms expiry for subscriptions (null for consumables)", and the service's derivation explicitly skips clock math when it is null, letting the stored state stand. **Third, money is integer micros**: `priceMicros` avoids floating-point drift entirely, paired with a separate `currency` string.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L33-L37), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L30-L38), [product.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/product/product.dart#L12-L18)

Identity follows deterministic conventions assigned by the service rather than by adapters: an entitlement's id is **`ent-<transactionId>`**, and a snapshot's id is **`snapshot-<userId>`**. Attribution has a documented fallback — the entitlement's `userId` is the request's `appAccountUserId` when present, otherwise the transaction id, so anonymous purchases still land somewhere addressable. These conventions are pinned by the behavioral contract (FR-002, FR-008) and are load-bearing for idempotency: re-granting the same transaction overwrites the same map key instead of duplicating.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L171), [spec.md](specs/001-subscription-port/spec.md#L87-L95), [spec.md](specs/001-subscription-port/spec.md#L123-L127)

## The Two State Enums

The model separates **what the store said** from **what the app decides**. `PurchaseState` is the store-outcome vocabulary — seven values covering success (`purchased`, `restored`), failure (`cancelled`, `failed`), timing (`pending`, `expired`), and the additive `revoked` value introduced for store-initiated revocations. `EntitlementState` is the gating vocabulary — six values, of which only `active` and `gracePeriod` pass a gate. The `revoked` value exists in both enums deliberately: stores revoke purchases, and the domain must be able to represent that revocation without re-deriving it away.

Sources: [purchase_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/purchase_state.dart#L1-L9), [entitlement_state.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/entitlement_state.dart#L4-L11), [enums/index.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/index.dart#L1-L9)

| `PurchaseState` | Meaning (store outcome) | Maps to `EntitlementState` |
|---|---|---|
| `purchased` | Store completed the purchase | `active` |
| `restored` | Recovered via restore | `active` |
| `pending` | Awaiting approval / payment retry | `pending` (never gates) |
| `expired` | Store reports the subscription lapsed | `expired` |
| `revoked` | Store revoked the transaction | `revoked` (preserved verbatim) |
| `cancelled` | User cancelled | `pending` (failure parking) |
| `failed` | Store-side failure | `pending` (failure parking) |

| `EntitlementState` | Gates? | Notes |
|---|---|---|
| `active` | **yes** | Before `expiresAt`, or no expiry at all |
| `gracePeriod` | **yes** | At/after `expiresAt`, strictly before `expiresAt + gracePeriod` |
| `expired` | no | At/after `expiresAt + gracePeriod` |
| `revoked` | no | Terminal; clock derivation never touches it |
| `pending` | no | Parked outcome; never clock-activated |
| `billingRetry` | no | Present in the enum and JSON map; not produced by the mapping |

The mapping table is not documentation prose — it is a literal `const` map inside the service, with `cancelled`/`failed` deliberately parked as `pending` because adapters are expected to raise typed errors instead of returning those states. The enum JSON contracts are equally explicit: `entitlement.g.dart` pins the wire strings (`'gracePeriod'`, `'billingRetry'`, …) in a generated enum map, so renaming a Dart value would be a wire-visible change.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L147-L162), [entitlement.g.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.g.dart#L35-L42)

```mermaid
stateDiagram-v2
    [*] --> active : purchased / restored
    [*] --> pending : pending (or cancelled/failed)
    [*] --> expired : expired outcome
    [*] --> revoked : revoked outcome
    active --> gracePeriod : now >= expiresAt
    gracePeriod --> expired : now >= expiresAt + grace
    active --> expired : now >= expiresAt + grace
    revoked --> revoked : preserved verbatim
    note right of revoked : never clock-derived, never gates
```

## How the Pieces Relate — and the StorePurchase Distinction

The critical modeling subtlety is that **the store port does not speak `Purchase`** — it speaks `StorePurchase`, a store-side DTO with `transactionId`, `productId`, `state`, `purchasedAt`, `expiresAt?`, `pendingFinish`, and an optional raw `receipt` for server validation. `Purchase` is the *domain* record: it replaces the transaction id with a domain `id` and adds the attributed `userId`. The service bridges the two by mapping each `StorePurchase` outcome straight into an `Entitlement` (the `Purchase` entity is exported as part of the public model but is not the service's working unit). Keeping the DTO and the entity distinct is what allows receipt/pendingFinish concerns to stay at the adapter boundary while the domain holds only gating-relevant data.

Sources: [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L22-L55), [purchase.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/purchase/purchase.dart#L10-L19), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L51-L74)

```mermaid
flowchart LR
    subgraph Store["Store boundary (adapter DTOs)"]
        SP["StorePurchase<br/>transactionId, receipt, pendingFinish"]
    end
    subgraph Domain["Domain entities (this page)"]
        P["Purchase<br/>id, userId"]
        E["Entitlement<br/>ent-&lt;transactionId&gt;"]
        S["EntitlementSnapshot<br/>snapshot-&lt;userId&gt;"]
    end
    SP -->|"_mapToEntitlement"| E
    E -->|"aggregated per user"| S
    P -.->|"same productId vocabulary"| E
```

Products are referenced by `productId`/`storeId` strings rather than object references — `Entitlement.productId` and `Purchase.productId` both point at a `Product`, and the in-memory store indexes its catalog by `storeId` while unknown ids are simply absent from fetch results. The snapshot is the only entity that composes another entity by value (`List<Entitlement>`), which is why its generated JSON nests full entitlement objects rather than ids.

Sources: [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L29-L33), [subscription_store.dart](packages/zuraffa_subscriptions/lib/src/domain/store/subscription_store.dart#L96-L98), [entitlement_snapshot.g.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement_snapshot/entitlement_snapshot.g.dart#L14-L18)

## Generated Shape: What Zorphy Gives You

Every entity ships as a trio of files with a strict division of labor. The hand-authored `.dart` file contains **only** the `$`-prefixed abstract spec. The `.zorphy.dart` part (ZorphyGenerator) materializes the concrete class: a public constructor with `required` named parameters, `final` fields (immutability), a `fromJson` factory, `copyWith` (null-coalescing, so only the given fields are replaced), a typed `copyWithField` plus `copyWith<Entity>`/`patchWith<Entity>` variants, field-based `operator ==` and `hashCode`, a `toString`, `toJsonLean`, and a `compareTo<Entity>` diff helper. The `.g.dart` part (JsonSerializableGenerator, marked **GENERATED CODE - DO NOT MODIFY BY HAND**) contributes only the `_$<Entity>FromJson`/`_$<Entity>ToJson` functions using `$checkedCreate` for checked decoding and `$enumDecode` against the generated enum map.

Sources: [product.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/product/product.dart#L1-L19), [entitlement.zorphy.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.zorphy.dart#L11-L53), [entitlement.g.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.g.dart#L1-L23)

```mermaid
flowchart LR
    A["$Entity abstract spec<br/>(hand-authored, .dart)"] --> B[ZorphyGenerator]
    B --> C[".zorphy.dart<br/>immutable class, copyWith,<br/>equality, compareTo, toJsonLean"]
    B --> D[".g.dart<br/>_$EntityFromJson / _$EntityToJson<br/>checked + enum maps"]
```

This generated shape is itself a contract: **FR-009 requires that all four entities round-trip `toJson` → `fromJson` preserving every field, that `copyWith` replaces only the given fields, and that equality is field-based** — the exact properties the generator emits. The practical consequence for developers is that entities are cheap, safe value objects: the service re-derives state by `copyWith(state: …)` rather than mutating, and tests can construct expected values with plain constructors and compare with `==`.

Sources: [spec.md](specs/001-subscription-port/spec.md#L128-L131), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L183-L189), [entitlement.zorphy.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.zorphy.dart#L155-L177)

## Where to Go Next

With the data model in hand, the natural next step is the contract that produces and consumes it: [The Store Port Contract: Products, Purchase, Restore, Finish](8-the-store-port-contract-products-purchase-restore-finish) details `SubscriptionStorePort`, `PurchaseRequest`, and `StorePurchase`. To see the boundary between hand-authored specs and generated code in full depth, read [Generated Code Boundaries: Zorphy Entities, JSON Parts and DO-NOT-EDIT Zones](10-generated-code-boundaries-zorphy-entities-json-parts-and-do-not-edit-zones). The state semantics summarized here — mapping, the revoked invariant, and clock derivation — are expanded in [Mapping Store Outcomes to Entitlement States](12-mapping-store-outcomes-to-entitlement-states) and [Clock Derivation: Active, Grace Window, Expiry and the Revoked Invariant](13-clock-derivation-active-grace-window-expiry-and-the-revoked-invariant), while snapshot consumption patterns live in [Snapshots and Feature Gating for UI and Telemetry](15-snapshots-and-feature-gating-for-ui-and-telemetry).