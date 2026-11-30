Dependency injection in `zuraffa_subscriptions` is not one mechanism but **two coexisting composition roots that share a single `GetIt` locator**, produced by different tools at different times and exposed at different visibility levels. Understanding which root your code is talking to — and what happens when you resolve a type neither root binds — is the difference between a wiring change that takes one line and a deferred `StateError` that surfaces on first use in production. This page dissects the hand-written root beside `SubscriptionService`, the generated `src/di/` tree emitted by the Zuraffa `zfa` CLI, the binding anatomy common to every generated file, the load-bearing registration order, and the flavor-switched simulation binding that swaps a remote data source for a mock at composition time.

Sources: [index.dart](packages/zuraffa_subscriptions/lib/src/di/index.dart#L1-L18), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205)

## Two Composition Roots, One Locator

The architectural fact that governs everything else on this page is that the package wires itself twice. The **hand-written root** is `registerSubscriptionDependencies`, defined at the bottom of the service file and exported through the public barrel. The **generated root** is `setupDependencies`, defined in `src/di/index.dart`, which fans out into three registration groups. Both accept a `GetIt` and register onto it; neither is aware of the other. The diagram below shows the topology, including the visibility asymmetry that most readers miss: the generated root is reachable only from inside the package.

```mermaid
graph TB
    App["Application / example main()"]
    GI["GetIt.instance"]

    subgraph Hand["Hand-written root — PUBLIC"]
        RSD["registerSubscriptionDependencies(getIt, {store})"]
        SP["SubscriptionStorePort"]
        SS["SubscriptionService"]
    end

    subgraph Gen["Generated root — package-private"]
        SD["setupDependencies(getIt)"]
        RUC["registerAllUseCases"]
        RDS["registerAllDataSources"]
        RSB["registerSimulationBindings"]
    end

    App -->|"store: adapter (optional)"| RSD
    App -.->|"not exported by the barrel"| SD
    GI --> RSD
    GI --> SD
    RSD --> SP
    RSD --> SS
    SD --> RUC
    SD --> RDS
    SD --> RSB
```

The public barrel exports nine symbols: the store port, the in-memory store, four entity files, two enums and the service file. Nothing under `src/di`, `src/data/repositories` or `src/data/datasources` appears in that list, which means `getIt`, `setupDependencies` and every generated binding are **implementation details of the package**, not part of its published contract. An application can call `registerSubscriptionDependencies` because the barrel re-exports the service file that defines it; an application cannot call `setupDependencies` at all.

Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27), [service_locator.dart](packages/zuraffa_subscriptions/lib/src/di/service_locator.dart#L1-L10)

| Dimension | Hand-written root | Generated root |
| --- | --- | --- |
| Symbol | `registerSubscriptionDependencies` | `setupDependencies` |
| Location | `src/subscription_service.dart` | `src/di/index.dart` |
| Publicly exported | Yes | No |
| Locator argument | Caller-supplied `GetIt` | Caller-supplied `GetIt` |
| Bound types | `SubscriptionStorePort`, `SubscriptionService` | 5 use cases, 1 remote data source, 1 conditional data source |
| Registration style | Cascade, lazy singletons | One function per type, lazy singletons |
| Flavor-aware | No | Yes — simulation group only |
| Editable | Yes | No — `GENERATED - DO NOT EDIT` |
| Behavioral contract | Spec 001 FR-010 | None in this repo's spec |

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205), [index.dart](packages/zuraffa_subscriptions/lib/src/di/index.dart#L1-L18), [spec.md](specs/001-subscription-port/spec.md#L132-L136)

## The Hand-Written Composition Root

`registerSubscriptionDependencies` is two registrations joined by a cascade. It binds the port first, defaulting to a fresh `InMemorySubscriptionStore()` when the caller supplies nothing, then constructs the service **with the port resolved from the locator** rather than with the raw parameter. That indirection is the whole point: it guarantees the service and any other consumer of `SubscriptionStorePort` see the same instance, so an injected StoreKit 2 or Play Billing adapter is honored everywhere rather than only inside the service.

```dart
void registerSubscriptionDependencies(
  GetIt getIt, {
  SubscriptionStorePort? store,
}) {
  getIt
    ..registerLazySingleton<SubscriptionStorePort>(
      () => store ?? InMemorySubscriptionStore(),
    )
    ..registerLazySingleton<SubscriptionService>(
      () => SubscriptionService(store: getIt<SubscriptionStorePort>()),
    );
}
```

Both registrations are **lazy**, which has three consequences worth internalizing. The store is not constructed until first resolution, so registration is free of side effects and cannot throw for a bad adapter. Repeated resolution returns the identical instance, because `registerLazySingleton` caches after the first factory call. And because the service factory dereferences `getIt<SubscriptionStorePort>()` rather than closing over `store`, the injected adapter and the service can never diverge.

Sources: [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L26-L38)

This behavior is pinned by the behavioral contract, not merely by convention. FR-010 states that the composition root must register the store port and `SubscriptionService` as lazy singletons on the provided `GetIt`, that repeated resolution yields identical instances, and that an injected store is honored — and the spec explicitly marks the requirement as already pinned by the shipped suite and outside the additive scope of feature 001. The TDD subject `subject_u10` encodes exactly those three assertions: `identical(service, getIt<SubscriptionService>())`, `identical(getIt<SubscriptionStorePort>(), getIt<SubscriptionStorePort>())`, and `identical(getIt<SubscriptionStorePort>(), injected)` together with `identical(service.store, injected)`.

Sources: [spec.md](specs/001-subscription-port/spec.md#L132-L136), [u10_subject.dart](packages/zuraffa_subscriptions/test/tdd/001-subscription-port/subjects/u10_subject.dart#L21-L38), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L237-L250)

Note the isolation discipline visible in the shipped test: it builds `GetIt.asNewInstance()` rather than touching `GetIt.instance`, so the composition root can be exercised without polluting the global locator. The TDD subject takes the locator as a parameter (`getit! as GetIt`) for the same reason. The example app is the only place in the repo that composes onto the global instance.

Sources: [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L237-L250), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L17-L43)

## The Generated Composition Root and the `di/` Tree

The generated root is a strict three-level hierarchy: one aggregator per concern, one file per bound type. `setupDependencies` imports the three aggregators and calls them in a fixed sequence; each aggregator imports its per-type files and calls each register function; each per-type file contains exactly one `registerLazySingleton` call. The tree is small enough to hold in your head, and its shape is the contract.

```
lib/src/di/
├── index.dart                                  setupDependencies(getIt)
├── service_locator.dart                        final GetIt getIt = GetIt.instance
├── datasources/
│   ├── index.dart                              registerAllDataSources(getIt)
│   └── entitlement_remote_datasource_di.dart   registerEntitlementRemoteDataSource
├── usecases/
│   ├── index.dart                              registerAllUseCases(getIt)
│   ├── create_entitlement_usecase_di.dart
│   ├── delete_entitlement_usecase_di.dart
│   ├── get_entitlement_list_usecase_di.dart
│   ├── get_entitlement_usecase_di.dart
│   └── update_entitlement_usecase_di.dart
└── simulation/
    ├── index.dart                              registerSimulationBindings(getIt)
    └── entitlement_simulation_datasource_di.dart
```

There is deliberately **no `repositories/` directory**. That absence is analyzed in a dedicated section below, because it is the single most consequential property of the generated graph.

Sources: [index.dart](packages/zuraffa_subscriptions/lib/src/di/index.dart#L1-L18), [usecases/index.dart](packages/zuraffa_subscriptions/lib/src/di/usecases/index.dart#L1-L18), [datasources/index.dart](packages/zuraffa_subscriptions/lib/src/di/datasources/index.dart#L1-L10)

`service_locator.dart` is the generated root's own front door and is worth reading in full, because it is eleven lines that define both the locator and the root's public surface:

```dart
// GENERATED - DO NOT EDIT
import 'package:zuraffa/zuraffa.dart';

export 'package:zuraffa/zuraffa.dart' show GetIt;

export 'index.dart' show setupDependencies;

final GetIt getIt = GetIt.instance;

// END GENERATED
```

Two facts follow. The generated stack targets the **global** `GetIt.instance`, unlike the hand-written root which accepts any locator — so the two roots are not interchangeable in tests. And `getIt` is re-exported from `service_locator.dart`, but since that file is not in the public barrel, the global locator remains package-private.

Sources: [service_locator.dart](packages/zuraffa_subscriptions/lib/src/di/service_locator.dart#L1-L10), [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27)

## Binding Anatomy: What Every Generated `*_di.dart` Contains

All seven per-type files are the same four-move pattern, and recognizing it lets you read any of them without surprise. Import the framework, import the abstraction and the implementation by relative path, declare a `void register<Type>(GetIt getIt)` function, and inside it call `registerLazySingleton<Type>` with a factory that either constructs with no arguments or resolves a constructor dependency from the locator.

The data source binding is the zero-dependency case — `EntitlementRemoteDataSource` has an implicit default constructor, so the factory is a bare tear-off. The use case bindings are the dependency case — each factory performs **constructor injection by service location**, pulling `EntitlementRepository` out of the locator at instantiation time.

| File | Bound type | Factory dependency | Notes |
| --- | --- | --- | --- |
| `datasources/entitlement_remote_datasource_di.dart` | `EntitlementRemoteDataSource` | none | Registered under the **concrete** type, not the interface |
| `usecases/create_entitlement_usecase_di.dart` | `CreateEntitlementUseCase` | `EntitlementRepository` | Identical shape for all five use cases |
| `usecases/get_entitlement_usecase_di.dart` | `GetEntitlementUseCase` | `EntitlementRepository` | |
| `usecases/get_entitlement_list_usecase_di.dart` | `GetEntitlementListUseCase` | `EntitlementRepository` | |
| `usecases/update_entitlement_usecase_di.dart` | `UpdateEntitlementUseCase` | `EntitlementRepository` | |
| `usecases/delete_entitlement_usecase_di.dart` | `DeleteEntitlementUseCase` | `EntitlementRepository` | |
| `simulation/entitlement_simulation_datasource_di.dart` | `EntitlementDataSource` | none | Conditional; the only flavor-switched binding |

Sources: [entitlement_remote_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/datasources/entitlement_remote_datasource_di.dart#L1-L12), [get_entitlement_usecase_di.dart](packages/zuraffa_subscriptions/lib/src/di/usecases/get_entitlement_usecase_di.dart#L1-L13), [get_entitlement_usecase.dart](packages/zuraffa_subscriptions/lib/src/domain/usecases/entitlement/get_entitlement_usecase.dart#L8-L21)

The concrete-type registration of the remote data source is not an oversight to correct casually. Because it is bound as `EntitlementRemoteDataSource` and not as `EntitlementDataSource`, a resolution of the **interface** in production mode has no binding at all — the interface is registered exclusively by the simulation group. Any repository or consumer written against `EntitlementDataSource` therefore resolves only when simulation mode is active.

Sources: [entitlement_remote_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/datasources/entitlement_remote_datasource_di.dart#L6-L10), [entitlement_simulation_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/entitlement_simulation_datasource_di.dart#L12-L19), [entitlement_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_datasource.dart#L6-L12)

## Registration Order Is Load-Bearing

`setupDependencies` registers use cases **first**, data sources second, simulation bindings last. Read naively that looks backwards — the use cases depend on the data layer, so surely the data layer should exist first. It works anyway, and the reason is the single most important mechanical property of this graph: **every factory is lazy, so dependency resolution is deferred to first access rather than performed at registration time**. Registering `GetEntitlementUseCase` does not call `getIt<EntitlementRepository>()`; it only stores a closure that will call it later.

```mermaid
flowchart TD
    A["setupDependencies(getIt)"] --> B["registerAllUseCases(getIt)"]
    B --> B1["5 × registerLazySingleton<br/>factories capture getIt&lt;EntitlementRepository&gt;"]
    B1 --> C["registerAllDataSources(getIt)"]
    C --> C1["registerLazySingleton&lt;EntitlementRemoteDataSource&gt;"]
    C1 --> D["registerSimulationBindings(getIt)"]
    D --> D0["SimulationFlavor.checkFlagConflicts()"]
    D0 --> D1{"kSimulationMode?"}
    D1 -->|"false"| D2["return — no binding added"]
    D1 -->|"true"| D3["unregister EntitlementDataSource if present"]
    D3 --> D4["registerLazySingleton&lt;EntitlementDataSource&gt;<br/>(EntitlementMockDataSource)"]
    D2 --> E["first getIt&lt;UseCase&gt;()<br/>→ resolves EntitlementRepository NOW"]
    D4 --> E
```

The ordering is therefore not a correctness requirement for the happy path — it is a **layering statement** that keeps the generated file readable top-down from the app-facing layer toward the infrastructure, and it is what makes the simulation group's position last non-negotiable. Because the simulation binding may unregister and replace a data source binding, it must run after the group it overrides; reversing the two would let the remote binding win.

Sources: [index.dart](packages/zuraffa_subscriptions/lib/src/di/index.dart#L11-L16), [usecases/index.dart](packages/zuraffa_subscriptions/lib/src/di/usecases/index.dart#L10-L16), [simulation/index.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/index.dart#L7-L10)

One asymmetry is worth stating precisely, because it bounds what you may assume about re-entry. Every `registerLazySingleton` call in the generated root is **unconditional**; the only guard in the entire tree is the `isRegistered`/`unregister` pair inside the simulation binding. The generated root is consequently not written to be safely re-invoked, and idempotence of composition is something the caller must provide by calling `setupDependencies` exactly once per locator.

Sources: [datasources/index.dart](packages/zuraffa_subscriptions/lib/src/di/datasources/index.dart#L6-L8), [simulation/entitlement_simulation_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/entitlement_simulation_datasource_di.dart#L14-L18)

## Simulation Mode: The Only Flavor-Switched Binding

Simulation mode is the mechanism by which the generated stack runs without a backend. It is implemented in exactly one file, and that file carries a header explaining both its provenance and its uniqueness: it is generated by `zfa make --di` or `zfa mock create`, it must not be hand-edited, and it is **the only generated binding that switches on the `SIMULATION` flavor define**. Everything else in `src/di/` is flavor-blind.

```dart
void registerEntitlementSimulationDataSource(GetIt getIt) {
  if (!kSimulationMode) return;
  if (getIt.isRegistered<EntitlementDataSource>())
    getIt.unregister<EntitlementDataSource>();
  getIt.registerLazySingleton<EntitlementDataSource>(
    () => EntitlementMockDataSource(),
  );
}
```

Three design decisions are compressed into those six lines. The `kSimulationMode` early return makes the binding a **no-op in release builds**, so no mock type is ever constructed in production. The `isRegistered`/`unregister` pair makes the swap **destructive-then-replacing** rather than additive, which is what allows a mock to supersede a real `EntitlementDataSource` binding without a duplicate-registration conflict. And the aggregator calls `SimulationFlavor.checkFlagConflicts()` *before* any conditional logic, so conflicting flavor defines fail loudly at composition time rather than silently producing a half-mocked graph.

Sources: [entitlement_simulation_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/entitlement_simulation_datasource_di.dart#L1-L19), [simulation/index.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/index.dart#L1-L10)

The substituted implementation is a full in-memory fake, not a stub. `EntitlementMockDataSource` implements `EntitlementDataSource` with `Loggable` and `FailureHandler` mixed in, serves reads from a static `EntitlementMockData.entitlements` list through the Zuraffa query helpers, mutates that list in place for `create`, `update` and `delete`, and throws `notFoundFailure` when an update targets an unknown id. It also accepts an optional `Duration? delay`, defaulting to 100 ms, which makes latency in simulated flows a constructor parameter rather than a code change.

Sources: [entitlement_mock_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart#L11-L53), [entitlement_mock_data.dart](packages/zuraffa_subscriptions/lib/src/data/mock/entitlement_mock_data.dart#L8-L32)

| Aspect | Production flavor | Simulation flavor |
| --- | --- | --- |
| `kSimulationMode` | `false` | `true` |
| `EntitlementDataSource` binding | **none** | `EntitlementMockDataSource` |
| `EntitlementRemoteDataSource` binding | Registered (concrete type) | Registered (concrete type) |
| `SimulationFlavor.checkFlagConflicts()` | Runs | Runs |
| Mock construction | Never | On first resolution |
| Data source behavior | `UnimplementedError` per method | Backed by static mock data |

Sources: [entitlement_remote_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_remote_datasource.dart#L7-L13), [entitlement_simulation_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/entitlement_simulation_datasource_di.dart#L12-L19)

Note that the remote data source is a generated placeholder whose every method throws `UnimplementedError('Implement remote <op>')`. It is registered in both flavors, which means the generated CRUD stack is structurally complete but functionally inert until a real transport is written — the same federated-sibling boundary described for the store port.

Sources: [entitlement_remote_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_remote_datasource.dart#L10-L35)

## The Unbound Repository: A Deferred Failure by Construction

Here is the finding that repays careful reading of the tree. All five use case factories resolve `getIt<EntitlementRepository>()`, and `DataEntitlementRepository` — the only `EntitlementRepository` implementation in the package — is generated and takes an `EntitlementDataSource` in its constructor. **Nothing in `src/di/` registers `EntitlementRepository`, and nothing registers `DataEntitlementRepository`.** There is no `di/repositories/` directory, and no register function for either type exists anywhere in the package.

Because registration is lazy, this defect is invisible at composition time. `setupDependencies(getIt)` completes successfully; the failure is deferred to the first resolution of any use case, at which point the factory executes and the locator has no binding to satisfy the dependency.

```mermaid
graph LR
    U["getIt&lt;GetEntitlementUseCase&gt;()"] --> F["factory executes"]
    F --> R["getIt&lt;EntitlementRepository&gt;()"]
    R --> X["NO BINDING<br/>deferred failure"]
    DS["getIt&lt;EntitlementDataSource&gt;()"] -.->|"simulation only"| M["EntitlementMockDataSource"]
    DR["DataEntitlementRepository"] -.->|"generated, never bound"| N["unreachable via locator"]
```

| Resolution | Registered? | Outcome |
| --- | --- | --- |
| `SubscriptionService` | Yes, hand-written root | Returns the service |
| `SubscriptionStorePort` | Yes, hand-written root | Returns the injected or in-memory store |
| `EntitlementRemoteDataSource` | Yes, generated | Constructs; methods throw `UnimplementedError` |
| `EntitlementDataSource` | Simulation only | Mock in simulation, unbound otherwise |
| Any `*UseCase` | Yes, generated | Registration succeeds; **first resolution fails** on the repository |
| `EntitlementRepository` | **No** | Unbound |
| `DataEntitlementRepository` | **No** | Unbound |

Sources: [entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/domain/repositories/entitlement_repository.dart#L8-L14), [data_entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/data/repositories/data_entitlement_repository.dart#L10-L15), [get_entitlement_usecase_di.dart](packages/zuraffa_subscriptions/lib/src/di/usecases/get_entitlement_usecase_di.dart#L7-L11)

The practical consequence is a testing blind spot with a precise shape. The repository's generated mock certification test pins the **data source** interface through typed tear-offs and behavioral calls, so drift in `EntitlementDataSource` breaks compilation of the test suite. Nothing exercises `setupDependencies`, and nothing resolves a use case through the locator — the only composition-root test in the repo targets `registerSubscriptionDependencies`. The generated half of the DI graph is therefore structurally verified by code generation and behaviorally unverified by tests. The day-zero smoke test states the reason plainly: a pure Dart package has no zfa-generated app module or DI container to construct, so the baseline check proves only that the runner itself is wired.

Sources: [entitlement_mock_contract_test.dart](packages/zuraffa_subscriptions/test/mock/entitlement/entitlement_mock_contract_test.dart#L1-L22), [bootstrap_smoke_test.dart](packages/zuraffa_subscriptions/test/bootstrap_smoke_test.dart#L1-L15), [subscription_test.dart](packages/zuraffa_subscriptions/test/subscription_test.dart#L237-L250)

## Composing an Application Against This Package

For application code the decision tree is short, because only one root is exported. If you need the subscription behavior — products, purchase, restore, finish, entitlements, snapshots — you compose with the hand-written root and you inject your adapter. If you need the generated CRUD stack, you are outside the published surface and must either add a binding yourself or work within the package.

```mermaid
flowchart TD
    S{"Which capability?"} -->|"Purchases & entitlements"| A["registerSubscriptionDependencies(getIt, store: adapter)"]
    A --> A1["getIt&lt;SubscriptionService&gt;()"]
    S -->|"Generated CRUD stack"| B["setupDependencies is package-private"]
    B --> B1["Add an EntitlementRepository binding yourself"]
    B1 --> B2["Bind DataEntitlementRepository(getIt&lt;EntitlementDataSource&gt;())"]
    B2 --> B3["Ensure EntitlementDataSource is bound<br/>(simulation) or write a real one"]
```

The example app demonstrates the sanctioned path end to end. It seeds an `InMemorySubscriptionStore` with a two-product catalog, calls `registerSubscriptionDependencies(GetIt.instance, store: store)`, and then resolves the service from the locator in `initState` with a constructor-injected fallback: `widget.service ?? GetIt.instance<SubscriptionService>()`. That fallback chain is the pattern to copy — explicit injection for tests and previews, locator resolution for the real app.

Sources: [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L17-L43), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L83-L90)

| Symptom | Root cause | Resolution |
| --- | --- | --- |
| `setupDependencies` is undefined in app code | Generated root is not in the public barrel | Use `registerSubscriptionDependencies`, or add a local binding |
| Service ignores your injected adapter | Service constructed with a stale port | Compose via `registerSubscriptionDependencies(getIt, store: adapter)` |
| Use case resolution fails at first access | `EntitlementRepository` is never registered | Register `DataEntitlementRepository` against a bound `EntitlementDataSource` |
| `EntitlementDataSource` unbound in release | Only the simulation group binds the interface | Bind a real implementation, or run with the simulation flavor |
| Remote data source methods throw | Generated placeholder transport | Supply a real data source implementation |
| Mock latency feels wrong in simulation | `EntitlementMockDataSource` default delay | Pass a `Duration` to the mock constructor |

Sources: [entitlement_simulation_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/entitlement_simulation_datasource_di.dart#L12-L19), [entitlement_mock_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart#L15-L18), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205)

## Where to Go Next

The composition root is the seam where every other layer meets, so the natural next reads are the layers it wires. For the generated CRUD stack that `setupDependencies` assembles — data sources, repository and the five use cases — see [Generated CRUD Stack: Data Sources, Repository and Use Cases](20-generated-crud-stack-data-sources-repository-and-use-cases). For the mock data source that simulation mode substitutes in, its static fixtures and the certification contract that pins the interface, see [Mock Data Sources and the Mock Certification Contract](21-mock-data-sources-and-the-mock-certification-contract). To understand why the generated tree exists at all and which files are regeneration targets, read [Generated Code Boundaries: Zorphy Entities, JSON Parts and DO-NOT-EDIT Zones](10-generated-code-boundaries-zorphy-entities-json-parts-and-do-not-edit-zones) and [Code Generation with build_runner and the Zorphy Builder](6-code-generation-with-build_runner-and-the-zorphy-builder).

For the hand-written root's other half, [The Scriptable In-Memory Store as Test Seam and Reference Adapter](17-the-scriptable-in-memory-store-as-test-seam-and-reference-adapter) covers the default adapter that `registerSubscriptionDependencies` falls back to, and [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling) covers the adapter you inject in its place. The behavioral requirement behind the hand-written root is documented in [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids), and the test that pins it in [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes). For the two-strata overview that frames this page, return to [Architecture Overview: Port, Service, Adapters and the Clean-Architecture Strata](7-architecture-overview-port-service-adapters-and-the-clean-architecture-strata).