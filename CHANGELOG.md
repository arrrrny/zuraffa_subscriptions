## 8.0.0-dev.72 - 2026-12-30

Release 8.0.0-dev.72: core/codegen 8.0.0-dev.72, zorphy 3.11.8, zuraffa_ci 1.5.13, mutation_test 2.0.11, mutation_gate 0.20.2

## 8.0.0-dev.70 - 2026-12-28

Mono-version alignment to 8.0.0-dev.70 (zuraffa_core ^8.0.0-dev.70, zorphy 3.11.7, zuraffa_ci 1.5.12, mutation_gate 0.20.1, mutation_test 2.0.9).

## 8.0.0-dev.66 - 2026-12-25

8.0.0-dev.66 train line (core/codegen/zuraffa/flutter dev.66), zorphy 3.11.4, mutation_gate 0.19.0, mutation_test 2.0.7, zuraffa_ci 1.5.8.

## 8.0.0-dev.63 - 2026-12-23

dev.63 release: zorphy 3.11.2, zuraffa_ci 1.5.7, mutation_test 2.0.5, mutation_gate 0.18.7

## 8.0.0-dev.61 - 2026-12-23

dev.61 release: zorphy 3.11.1, zuraffa_ci 1.5.5, mutation_test 2.0.4, mutation_gate 0.18.6

## 8.0.0-dev.60 - 2026-12-22

dev.60 release: zorphy 3.11.0, zuraffa_ci 1.5.4, mutation_test 2.0.3, mutation_gate 0.18.5

## 8.0.0-dev.47 - 2026-12-17

8.0.0-dev.47: zorphy 3.9.6 line alignment

## 8.0.0-dev.46 - 2026-12-17

8.0.0-dev.46: carry the closed-upstream fix #2156 so locked consumers can proceed

## 8.0.0-dev.45 - 2026-12-17

Zuraffa 8.0.0-dev.45: zorphy ^3.9.5, zuraffa_core ^8.0.0-dev.45

## 8.0.0-dev.37 - 2026-12-13

Dependency alignment for the zuraffa 8 baseline: `zuraffa_core ^8.0.0-dev.37`,
`zorphy`/`zorphy_annotation ^3.8.2`. Zorphy parts regenerated against 3.8.2
(the generated entities now implement `ZorphyBoundedWireEncodable`).

## 8.0.0-dev.34 - 2026-12-13

First v8 publication of zuraffa_subscriptions on pub.dev: the Zuraffa v8 kernel
migration shipped in 8.0.0-dev.33 (`zuraffa_core` 8 replaces the `zuraffa` 7.x
dependency, `get_it` is gone, entities use Zorphy 3 archetypes with no
`*.g.dart` parts, and `SubscriptionsModule` is the composition root). Verified
against `zorphy_annotation` 3.8.0 with the consumer resolution.

## 7.6.1 - 2026-11-20

7.6.1: pub.dev score improvements across the fleet — added a pana-recognized example/README.md to 12 packages (zuraffa_observability, session, storage, graphql, minio, tui, ffi, vendure, flutter, inappwebview, ocr, purchase); cleared all analyzer infos in zuraffa and zuraffa_flutter (deprecated flutter/material.dart -> material_ui, withOpacity -> withValues) for 50/50 static analysis.

## 7.6.0 - 2026-11-19

Fleet release 7.6.0: zuraffa_observability moves its OTel base to dartastic_opentelemetry with a sealed test-capture seam + facade re-exports (issue #4); zuraffa_vendure + zuraffa_graphql adopt graphql_plus ^5.3.0; fleet-wide zorphy/zorphy_annotation raised to ^2.5.1 with all entities regenerated from scratch.

## 7.5.0 - 2026-11-15

Release 7.5.0: Signal-backed view-state migration template with SignalScope ownership (#2076); signal listener/subscription cleanup on eager-delivery throw (#2081, #2083); UseCase/StreamUseCase catch-all SEVERE logs now carry the cause (#2077, #2079); dependencies upgraded and pinned to latest resolvable.

## 7.4.2 - 2026-11-13

- Mono-version fleet alignment to 7.4.2; internal dependencies refreshed; xml override 7.1.0.

## 7.4.1 - 2026-11-11

Fleet release 7.4.1: core adds zfa tunnel (Cloudflare-hosted MCP servers), MCP streamable-HTTP transport with usecase tools, blocking lifecycle hooks (#2032), typed tool param coercion (#2061); whole fleet mono-aligned to 7.4.1.

## 7.3.6 - 2026-11-02

- Mono-version fleet alignment to 7.3.6; internal dependencies refreshed; xml override 7.1.0.

## 7.3.2 - 2026-10-31

Mono-version fleet alignment to 7.3.2: outbound send port lands in zuraffa_intents (shareText/shareFiles behind ShareIntentService); the whole family ships at one version.

## 7.3.0 - 2026-10-28

- Mono-version fleet alignment: the whole zuraffa family ships at 7.3.0 together with the core.
- `zuraffa` dependency constraints unified to ^7.3.0; cross-family constraints move with the release.
- Fleet-wide `dependency_overrides: xml: 7.1.0`; README install guides refreshed to 7.3.0.

## 7.2.0 - 2026-10-28

- Mono-version fleet alignment: the whole zuraffa family now ships at the same version as the core.
- `zuraffa` dependency constraint unified to ^7.2.0 across the fleet.
- zuraffa_storage now wraps the maintained `zuraffa_minio` fork instead of the abandoned `minio` package (xml 7 compatible).
- Fleet-wide `dependency_overrides: xml: 7.1.0` policy; README install guides refreshed to the release version.

# Changelog

## 2.0.0

### Breaking

- Widen the `zuraffa` constraint to `^7.0.1` (was `^6.2.2`). Consumers
  still on zuraffa 6.x must upgrade to 7.x before taking this version.
  No API changes ship with this bump — the package's public surface is
  unchanged; only the supported zuraffa range moves.

### Changed

- All dependencies moved to their latest releases: `get_it ^9.3.0`,
  `zorphy_annotation ^2.4.3`, `build_runner ^2.16.2`, `lints ^6.1.0`,
  `mutation_test ^1.8.1`, `test ^1.32.0`.
- Dropped `mocktail` from `dev_dependencies`. Nothing imported it and
  nothing depended on it transitively — the certified mocks come from
  `package:zuraffa/mock.dart`, which ships its own fakes.

### Notes

- zuraffa 7 split its heavy integrations (GraphQL, MinIO,
  OpenTelemetry) out of the core manifest into opt-in companion
  packages. That graph is entirely irrelevant to subscriptions, so the
  upgrade sheds ~15 transitive packages (`graphql`, `minio`,
  `opentelemetry`, the `gql_*` link stack, `rxdart`, `protobuf`, …)
  from every consumer's lockfile.

## 1.0.1

- **Example app** — a fully working subscriptions demo on android, ios
  and macos (`packages/zuraffa_subscriptions/example`): browse the
  catalog, purchase, finish the store transaction, and watch the
  entitlement land in the snapshot. One panel per
  `SubscriptionStorePort` operation (products / purchase /
  finishPurchase / restoreFor / entitlements), with
  `SubscriptionException`s surfaced verbatim in the error banner.
- The `InMemorySubscriptionStore` seeded with the demo catalog is the
  example's simulator seam — the same app code runs against the real
  StoreKit 2 / Play Billing adapters by passing a different store port.
- A full-flow widget test drives catalog → purchase → finish →
  entitlement → restore as executable documentation.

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
