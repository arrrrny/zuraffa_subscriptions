# zuraffa_subscriptions — monorepo

Typed in-app purchases and subscriptions for the
[Zuraffa](https://pub.dev/packages/zuraffa) ecosystem: a scriptable store
port behind a service that maps store transactions into derived
entitlements.

## Packages

| Package | Description |
| --- | --- |
| [`packages/zuraffa_subscriptions`](packages/zuraffa_subscriptions/) | App-facing package: `SubscriptionStorePort`, `SubscriptionService`, entitlement gating + snapshots, scriptable in-memory store |

The StoreKit 2 / Play Billing adapters are federated siblings and would
slot in as `packages/zuraffa_subscriptions_<platform>`.

Publish from the package directory (`packages/zuraffa_subscriptions`);
the workflow lives in [`PUBLISH.md`](PUBLISH.md).

See [`specs/`](specs/) for the spec-driven development records
(`specs/001-subscription-port` pins the behavioral contract, driven
through the `zfa tdd` cycle).
