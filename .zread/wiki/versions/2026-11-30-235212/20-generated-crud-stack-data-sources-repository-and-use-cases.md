The `zuraffa_subscriptions` package contains two distinct code populations that share the `Entitlement` entity but never touch each other. The first is the **hand-authored subscription domain** — the store port, the `SubscriptionService`, and the in-memory store that this wiki documents elsewhere. The second is a **machine-generated CRUD stack** produced by the `zfa` CLI (`zfa make Entitlement --methods=create,get,getList,update,delete --repository`), which scaffolds a conventional Clean Architecture pipeline of data sources, a repository, and five use cases. This page dissects that generated stack layer by layer, documents the exact contracts it emits, and — critically — exposes the wiring boundary where the generated code stops short of the composition root. Every file discussed here carries a `// GENERATED - DO NOT EDIT` header and is regenerated wholesale by the Zorphy/`zfa` toolchain rather than edited by hand.
Sources: [entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/domain/repositories/entitlement_repository.dart#L1-L3), [data_entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/data/repositories/data_entitlement_repository.dart#L1-L3)

## Two Parallel Worlds Sharing One Entity
Before examining the stack itself, the single most important architectural fact to internalize is that the generated CRUD pipeline is **orthogonal** to the subscription runtime. The public barrel file exports the store port, the in-memory store, the domain entities, and the `SubscriptionService`, but it deliberately exports **none** of the generated data sources, repositories, use cases, or DI bindings — they live under `lib/src/` and are reachable only by direct path import. The `SubscriptionService` and `InMemorySubscriptionStore` contain no reference to `UseCase`, `Repository`, `DataSource`, or `getIt`; the only `getIt` usage in the service is its own separate `registerSubscriptionDependencies` function that binds the store port and the service. The generated stack therefore compiles and certifies in isolation, sharing only the `Entitlement` entity type with the runtime the rest of this wiki describes.
Sources: [zuraffa_subscriptions.dart](packages/zuraffa_subscriptions/lib/zuraffa_subscriptions.dart#L19-L27), [subscription_service.dart](packages/zuraffa_subscriptions/lib/src/subscription_service.dart#L193-L205)

The diagram below shows the generated stack as a self-contained Clean Architecture sandwich. The **domain** layer holds the abstract `EntitlementRepository` and the five use cases; the **data** layer holds `DataEntitlementRepository` and the data source family; the **DI** layer wires use cases and data sources but — as the dashed edge indicates — never binds the repository. The `Entitlement` entity and the `zuraffa` primitive types (`QueryParams`, `UpdateParams`, `EntitlementPatch`, `UseCase`) are the shared vocabulary threaded through every tier.

```mermaid
graph TD
    subgraph Domain["Domain layer (abstract)"]
        UC["Create/Get/GetList/Update/Delete UseCase"]
        Repo["EntitlementRepository (abstract)"]
    end
    subgraph Data["Data layer (concrete)"]
        DataRepo["DataEntitlementRepository"]
        DS["EntitlementDataSource (abstract)"]
        Remote["EntitlementRemoteDataSource (throws)"]
        Mock["EntitlementMockDataSource (in-memory)"]
    end
    subgraph DI["DI layer (GetIt bindings)"]
        UCbind["registerAllUseCases"]
        DSbind["registerAllDataSources + Simulation"]
    end
    UC --> Repo
    DataRepo -. implements .-> Repo
    DataRepo --> DS
    Remote -. implements .-> DS
    Mock -. implements .-> DS
    UCbind -. resolves getIt EntitlementRepository .-> Repo
    DSbind --> Remote
    DSbind --> Mock
    Repo -. "NOT BOUND in DI" .-> DataRepo
```

Sources: [entitlement_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_datasource.dart#L6-L12), [di/index.dart](packages/zuraffa_subscriptions/lib/src/di/index.dart#L11-L16)

## The Uniform Five-Method Contract
Every layer of the stack is generated from a single method manifest, so the five CRUD operations appear with identical signatures at each tier. The abstract `EntitlementDataSource` declares them with `zuraffa` parameter objects; the domain `EntitlementRepository` mirrors them exactly; `DataEntitlementRepository` forwards each call verbatim to its injected data source; and each use case wraps one repository call behind a cancellation-aware `execute`. The table below is the canonical method map — the parameter and return types are the load-bearing contract that the mock certification later pins.

| Method | Parameter type | Return type | Use case base class |
| --- | --- | --- | --- |
| `create` | `Entitlement` | `Future<Entitlement>` | `UseCase<Entitlement, Entitlement>` |
| `get` | `QueryParams<Entitlement>` | `Future<Entitlement>` | `UseCase<Entitlement, QueryParams<Entitlement>>` |
| `getList` | `ListQueryParams<Entitlement>` | `Future<List<Entitlement>>` | `UseCase<List<Entitlement>, ListQueryParams<Entitlement>>` |
| `update` | `UpdateParams<String, EntitlementPatch>` | `Future<Entitlement>` | `UseCase<Entitlement, UpdateParams<String, EntitlementPatch>>` |
| `delete` | `DeleteParams<String>` | `Future<void>` | `CompletableUseCase<DeleteParams<String>>` |

Sources: [entitlement_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_datasource.dart#L7-L11), [entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/domain/repositories/entitlement_repository.dart#L8-L14)

Note the one asymmetry the generator introduces: `delete` returns `Future<void>` and its use case extends `CompletableUseCase` rather than the generic `UseCase`, because there is no value to thread back. The other four use cases are all `UseCase<ResultType, ParamsType>` where the first type argument is the return and the second is the `execute` input. This distinction matters when you consume the stack programmatically, since `CompletableUseCase` exposes a narrower surface than its generic sibling.
Sources: [delete_entitlement_usecase.dart](packages/zuraffa_subscriptions/lib/src/domain/usecases/entitlement/delete_entitlement_usecase.dart#L7-L20), [create_entitlement_usecase.dart](packages/zuraffa_subscriptions/lib/src/domain/usecases/entitlement/create_entitlement_usecase.dart#L8-L20)

## Data Sources: The Abstract Seam and Its Two Implementations
The data source tier is where the generator emits the most interesting variation, because it produces one abstract interface and two concrete implementations that occupy opposite ends of the fidelity spectrum. `EntitlementDataSource` is a thin abstract contract mixed with `Loggable` and `FailureHandler` from `package:zuraffa`, giving every implementation structured logging and a uniform failure vocabulary for free. `EntitlementRemoteDataSource` implements the interface but every method throws `UnimplementedError('Implement remote ...')` — it is a **compile-time placeholder** meant to be filled in by a real StoreKit/Play Billing adapter author. `EntitlementMockDataSource`, by contrast, is fully functional: it reads and mutates the static `EntitlementMockData.entitlements` list behind an injectable `Duration` delay (default 100 ms), logging each operation and raising `notFoundFailure` when an update targets a missing id.
Sources: [entitlement_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_datasource.dart#L6-L12), [entitlement_remote_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_remote_datasource.dart#L7-L36), [entitlement_mock_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart#L12-L53)

The mock's `update` is the only method with real logic worth tracing: it locates the existing entity by `params.id`, applies the `EntitlementPatch` via `params.data.applyTo(existing)`, and swaps the result back into the list by index. That `applyTo` call is the bridge into the Zorphy-generated patch machinery — `EntitlementPatch` extends `PatchBase` and its `applyTo` delegates to the entity's `patchWithEntitlement`, which walks a `patchMap` keyed by the `Entitlement$` field enum and applies either a raw value, a `Patch`, or a function per field. This is why the CRUD stack and the Zorphy entity generation are coupled: the `update` path is only type-safe because the entity file emits a matching `EntitlementPatch` and `EntitlementFields`.
Sources: [entitlement_mock_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart#L29-L44), [entitlement.zorphy.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.zorphy.dart#L285-L319)

## Repository: A Transparent Forwarder
`DataEntitlementRepository` is the thinnest artifact in the entire stack — a pure delegation layer with no logic of its own. It holds a single `EntitlementDataSource` dependency and forwards each of the five calls to it unchanged, mixing in the same `Loggable, FailureHandler` pair as the data source. Its purpose is purely architectural: it lets the domain depend on the abstract `EntitlementRepository` while the data layer owns the concrete `DataEntitlementRepository`, preserving the dependency-inversion boundary that Clean Architecture demands. Because it adds no behavior, all failure semantics, logging, and delay behavior originate in the underlying data source and pass through untouched.
Sources: [data_entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/data/repositories/data_entitlement_repository.dart#L10-L41), [entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/domain/repositories/entitlement_repository.dart#L8-L14)

## Use Cases: Cancellation-Aware Orchestration
The five use cases form the top of the generated stack and are the only tier that adds behavior beyond forwarding: each wraps its repository call in a `cancelToken?.throwIfCancelled()` guard before delegating. This makes every use case cooperatively cancellable — a caller that passes a `CancelToken` can abort the operation before it reaches the repository, which is the standard `zuraffa` pattern for long-running work. `CreateEntitlementUseCase` takes and returns a bare `Entitlement`; `GetEntitlementUseCase` and `GetEntitlementListUseCase` take query-param objects; `UpdateEntitlementUseCase` takes `UpdateParams<String, EntitlementPatch>`; and `DeleteEntitlementUseCase` takes `DeleteParams<String>` and returns `void`. Each holds its `EntitlementRepository` as a constructor-injected `final` field, making them trivially unit-testable with a fake repository.
Sources: [create_entitlement_usecase.dart](packages/zuraffa_subscriptions/lib/src/domain/usecases/entitlement/create_entitlement_usecase.dart#L8-L21), [update_entitlement_usecase.dart](packages/zuraffa_subscriptions/lib/src/domain/usecases/entitlement/update_entitlement_usecase.dart#L8-L22), [get_entitlement_list_usecase.dart](packages/zuraffa_subscriptions/lib/src/domain/usecases/entitlement/get_entitlement_list_usecase.dart#L8-L22)

## Dependency Injection and the Unbound Repository
The DI tier is generated as a tree of `registerLazySingleton` functions under `lib/src/di/`, aggregated by `index.dart` files. `setupDependencies(getIt)` calls three registrars in order: `registerAllUseCases`, `registerAllDataSources`, then `registerSimulationBindings`. The use-case bindings each resolve their dependency with `getIt<EntitlementRepository>()`, and the data-source bindings register the concrete `EntitlementRemoteDataSource` under its concrete type. The simulation binding is the only one that switches behavior: guarded by `if (!kSimulationMode) return`, it unregisters any existing `EntitlementDataSource` and rebinds it to `EntitlementMockDataSource`, so running with the simulation flavor define transparently swaps the throwing remote for the functional mock.
Sources: [di/index.dart](packages/zuraffa_subscriptions/lib/src/di/index.dart#L11-L16), [create_entitlement_usecase_di.dart](packages/zuraffa_subscriptions/lib/src/di/usecases/create_entitlement_usecase_di.dart#L7-L11), [entitlement_simulation_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/entitlement_simulation_datasource_di.dart#L12-L19)

Here lies the single most consequential finding of this analysis: **the repository is generated but never bound**. A repository-wide search shows `EntitlementRepository` is only ever *resolved* (in the five use-case bindings) and *implemented* (by `DataEntitlementRepository`), but no `register...Repository` function exists anywhere under `lib/src/di/`, and there is no `di/repositories/` directory. Consequently, the first time any use case is resolved through `getIt`, the `getIt<EntitlementRepository>()` call will throw because nothing registered a binding for that abstract type. The generated stack is therefore **structurally complete but operationally inert** out of the box — it compiles, analyzes clean, and passes its mock certification, yet cannot be invoked end-to-end without a hand-written repository registration that the generator did not emit.
Sources: [di/datasources/index.dart](packages/zuraffa_subscriptions/lib/src/di/datasources/index.dart#L6-L8), [data_entitlement_repository.dart](packages/zuraffa_subscriptions/lib/src/data/repositories/data_entitlement_repository.dart#L10-L15)

The following sequence diagram traces what actually happens at runtime when a consumer resolves and invokes `CreateEntitlementUseCase`, making the missing binding explicit at the point of failure.

```mermaid
sequenceDiagram
    participant App
    participant GetIt
    participant UC as CreateEntitlementUseCase
    participant Repo as EntitlementRepository
    participant DS as EntitlementDataSource
    App->>GetIt: getIt<CreateEntitlementUseCase>()
    GetIt-->>App: CreateEntitlementUseCase (lazy)
    App->>UC: execute(entitlement, cancelToken)
    UC->>UC: cancelToken?.throwIfCancelled()
    UC->>GetIt: getIt<EntitlementRepository>() [at construction]
    Note over GetIt,Repo: No binding registered -> throws
    Repo--xUC: (unreachable) repository.create
    DS--xRepo: (unreachable) dataSource.create
```

Sources: [create_entitlement_usecase_di.dart](packages/zuraffa_subscriptions/lib/src/di/usecases/create_entitlement_usecase_di.dart#L8-L10), [create_entitlement_usecase.dart](packages/zuraffa_subscriptions/lib/src/domain/usecases/entitlement/create_entitlement_usecase.dart#L13-L20)

## Mock Certification: Pinning the Contract
Although the stack is not runtime-wired, its data source tier is rigorously certified. The file `entitlement_mock_contract_test.dart` pins every `EntitlementDataSource` member through the **interface type** using typed tear-offs, so any drift in a method signature breaks compilation and turns the certification red. The companion `mock-cert.Entitlement.json` artifact records the certification result: all five methods `satisfied: true`, a sandbox run of `dart` with zero analyze issues and 5/5 tests passing, and a `contract_digest` hash over the contract. This certification is what guarantees the mock and remote data sources stay interchangeable behind the abstract seam — a property the DI simulation binding relies on when it swaps one for the other.
Sources: [entitlement_mock_contract_test.dart](packages/zuraffa_subscriptions/test/mock/entitlement/entitlement_mock_contract_test.dart#L16-L37), [mock-cert.Entitlement.json](packages/zuraffa_subscriptions/test/mock/entitlement/mock-cert.Entitlement.json#L1-L38)

## Reading the Stack as a Consumer
To use the generated stack you must do three things the generator leaves to you: register a repository binding (`getIt.registerLazySingleton<EntitlementRepository>(() => DataEntitlementRepository(getIt<EntitlementDataSource>()))`), ensure a data source is bound for your flavor (the remote is bound by default; the mock only in simulation mode), and import the stack by direct path since the barrel file omits it. Once wired, the consumption pattern is uniform: resolve the use case from `getIt`, call `execute` with the appropriate params object and an optional `CancelToken`, and await the typed result. The table below summarizes the registration state of each generated artifact so the gap is unambiguous.

| Artifact | Generated | Bound in DI | Runtime reachable |
| --- | --- | --- | --- |
| `EntitlementRemoteDataSource` | Yes | Yes (concrete type) | Yes |
| `EntitlementMockDataSource` | Yes | Yes (simulation only) | Simulation mode |
| `EntitlementDataSource` (abstract) | Yes | Rebound in simulation | Simulation mode |
| `DataEntitlementRepository` | Yes | **No** | No |
| `EntitlementRepository` (abstract) | Yes | **No** | No |
| Five use cases | Yes | Yes (lazy) | Only if repository bound |

Sources: [di/datasources/index.dart](packages/zuraffa_subscriptions/lib/src/di/datasources/index.dart#L6-L8), [di/usecases/index.dart](packages/zuraffa_subscriptions/lib/src/di/usecases/index.dart#L10-L16), [di/simulation/index.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/index.dart#L7-L10)

## Where to Go Next
The generated CRUD stack is best understood as the *scaffolding* layer of the package, distinct from the *runtime* layer that actually powers subscriptions. To see how the abstract data source seam is meant to be filled by a real adapter, continue to [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling). For the full story of how the mock data source and its certification contract are produced and consumed, read [Mock Data Sources and the Mock Certification Contract](21-mock-data-sources-and-the-mock-certification-contract). To understand the composition root that *does* wire the runtime (store port plus service) and how simulation mode is defined, see [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode). Finally, the Zorphy entity generation that makes `EntitlementPatch` and the `update` path type-safe is documented in [Generated Code Boundaries: Zorphy Entities, JSON Parts and DO-NOT-EDIT Zones](10-generated-code-boundaries-zorphy-entities-json-parts-and-do-not-edit-zones).