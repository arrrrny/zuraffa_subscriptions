The `zuraffa_subscriptions` package ships a generated CRUD scaffold for the `Entitlement` entity, and that scaffold includes a **mock data source** plus a **certification contract** that together let the stack run and be verified without a backend. This page dissects those two mock artifacts — the generated mock *data* and the generated mock *data source* — and then explains the certification machinery that pins the data source to its interface, receipts the result, and gates the TDD pipeline on that receipt. It is the deep-dive companion to the CRUD stack overview; the dependency-injection wiring that *consumes* the mock is covered separately in [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode).

Sources: [entitlement_mock_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart#L1-L16), [entitlement_mock_data.dart](packages/zuraffa_subscriptions/lib/src/data/mock/entitlement_mock_data.dart#L1-L7)

## Two Mock Artifacts, One Interface
Everything on this page orbits a single abstract seam, `EntitlementDataSource`, which declares the five CRUD operations with `zuraffa` parameter objects. The generator emits **two** concrete artifacts against that seam: a *mock data source* (`EntitlementMockDataSource`) that implements the interface with in-memory behavior, and a *mock data* holder (`EntitlementMockData`) that supplies the typed seed records the data source reads and mutates. A third, parallel mock-data file exists for the `EntitlementState` enum, following the identical shape. The certification contract then binds the data source to the interface through a generated test and a JSON receipt.

```mermaid
graph TD
    subgraph Contract["Certification contract"]
        CT["entitlement_mock_contract_test.dart<br/>(signature pins + behavioral)"]
        RC["mock-cert.Entitlement.json<br/>(receipt + sandbox + digest)"]
    end
    subgraph Runtime["Mock runtime artifacts"]
        DS["EntitlementMockDataSource<br/>implements EntitlementDataSource"]
        DATA["EntitlementMockData<br/>static seed list + accessors"]
        ENUM["EntitlementStateMockData<br/>enum seed list"]
    end
    IFACE["EntitlementDataSource (abstract)"]
    DS -. implements .-> IFACE
    DS -->|"reads / mutates"| DATA
    CT -->|"pins through interface type"| IFACE
    CT -->|"instantiates"| DS
    CT -->|"consumes"| DATA
    RC -->|"receipts"| CT
    RC -->|"receipts"| DS
```

Sources: [entitlement_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_datasource.dart#L6-L12), [entitlement_mock_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart#L11-L18), [entitlement_state_mock_data.dart](packages/zuraffa_subscriptions/lib/src/data/mock/entitlement_state_mock_data.dart#L5-L11)

## Anatomy of the Mock Data Holder
`EntitlementMockData` is a static-only class — no instances, no constructor — that exposes a mutable `List<Entitlement>` named `entitlements` seeded with three records. Each record is built with deterministic, index-derived values: `id`, `userId`, and `productId` are the literal strings `'id 1'`, `'userId 1'`, etc., while `state` is chosen by rotating through the enum with `EntitlementState.values[index % length]` so successive records land on different states. The `grantedAt`/`expiresAt` pair is deliberately varied: the third record sets `expiresAt: null` to exercise the nullable branch. The class then layers a family of named accessors on top of the seed list — `sampleEntitlement`, `sampleList`, `emptyList`, and `largeEntitlementList` — the last of which generates one hundred records via a private `_createEntitlement(seed)` helper that scales the seed values by ten and nulls `expiresAt` every third record.

| Accessor | Type | Source | Purpose |
| --- | --- | --- | --- |
| `entitlements` | `List<Entitlement>` | 3 hard-coded records | Mutable working set the data source mutates |
| `sampleEntitlement` | `Entitlement` | `entitlements.first` | Single typed default for `create`/`get`/`update` |
| `sampleList` | `List<Entitlement>` | `entitlements` | Non-empty list default |
| `emptyList` | `List<Entitlement>` | `<Entitlement>[]` | Empty-list edge case |
| `largeEntitlementList` | `List<Entitlement>` | `List.generate(100, …)` | Volume / pagination-style input |

Sources: [entitlement_mock_data.dart](packages/zuraffa_subscriptions/lib/src/data/mock/entitlement_mock_data.dart#L7-L53)

The enum mock, `EntitlementStateMockData`, is the same template applied to a scalar type: a static `entitlementStates` list seeded by rotating `EntitlementState.values`, plus `sampleEntitlementState`, `sampleList`, `emptyList`, and a hundred-element `largeEntitlementStateList` built from `_createEntitlementState(seed)`. The generator emits one such file per entity *and* per enum it discovers, which is why the enum barrel and the entity barrel both resolve to mock-data siblings.

Sources: [entitlement_state_mock_data.dart](packages/zuraffa_subscriptions/lib/src/data/mock/entitlement_state_mock_data.dart#L6-L24), [enums/index.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/enums/index.dart#L5-L8)

## The Mock Data Source at Runtime
`EntitlementMockDataSource` is the behavioral half of the mock. It mixes in `Loggable` and `FailureHandler` (both from `package:zuraffa/mock.dart`), implements `EntitlementDataSource`, and takes an optional `Duration? delay` that defaults to 100 ms — every method awaits `Future<void>.delayed(_delay)` before touching data, which simulates network latency so callers exercise their loading states. The five methods map onto the seed list as follows: `get` delegates to the framework's `List<Entitlement>.query(params)` extension; `getList` returns a defensive copy via `List<Entitlement>.of(...)`; `create` appends and returns the argument; `delete` removes by id with `removeWhere`; and `update` is the only method with real logic — it locates the record by `params.id` (throwing `notFoundFailure(...)` from the `FailureHandler` mixin when absent), applies the patch, and swaps the result back by index.

| Method | Framework type used | Behavior on the seed list |
| --- | --- | --- |
| `get` | `QueryParams<Entitlement>` + `.query()` | Filters `entitlements` through the framework query extension |
| `getList` | `ListQueryParams<Entitlement>` | Returns a defensive copy of all records |
| `create` | `Entitlement` | Appends and returns the argument |
| `update` | `UpdateParams<String, EntitlementPatch>` | Finds by id, `applyTo`, replaces by index, `notFoundFailure` if missing |
| `delete` | `DeleteParams<String>` | `removeWhere` by id |

Sources: [entitlement_mock_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart#L12-L72)

The `update` path is the seam's most instructive detail because it bridges into the Zorphy-generated patch algebra. `params.data.applyTo(existing)` calls `EntitlementPatch.applyTo`, which delegates to `entity.patchWithEntitlement(this)` — the generated patcher that walks each field descriptor and applies only the fields present in the patch map. This is the same `applyTo` contract the production remote adapter would rely on, so the mock exercises the real patch semantics rather than a shortcut.

Sources: [entitlement_mock_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_mock_datasource.dart#L29-L44), [entitlement.zorphy.dart](packages/zuraffa_subscriptions/lib/src/domain/entities/entitlement/entitlement.zorphy.dart#L285-L319)

## The Mock Certification Contract
The certification contract is a generated test, `entitlement_mock_contract_test.dart`, whose header states its purpose plainly: it is auto-generated by `zfa mock create Entitlement --certify`, and *every* method the `EntitlementDataSource` interface declares is pinned through the **interface type** using typed tear-offs plus behavioral calls, so removing or re-signaturing any interface member breaks the file's compilation and turns the certification red. The test instantiates the mock behind the interface type (`final EntitlementDataSource dataSource = EntitlementMockDataSource();`) and then, per method, performs a two-part assertion: a **signature pin** that assigns the method to a typed function variable (e.g. `final Future<Entitlement> Function(Entitlement) create$ = dataSource.create;`) and a **behavioral call** that invokes the method with typed default data and asserts the result is the expected type without throwing.

```mermaid
flowchart TD
    A["zfa mock create Entitlement --certify"] --> B["Generate entitlement_mock_contract_test.dart"]
    B --> C{"For each interface member"}
    C --> D["Signature pin:<br/>typed tear-off assignment"]
    C --> E["Behavioral call:<br/>typed default input, assert type"]
    D --> F["Interface drift breaks compilation → cert red"]
    E --> G["Fake throws / wrong type → test red"]
    F --> H["zfa mock certify Entitlement"]
    G --> H
    H --> I["Sandbox: dart analyze + dart test"]
    I --> J["Write mock-cert.Entitlement.json receipt"]
    J --> K["Hash receipt into fixtures/manifest.json"]
```

Sources: [entitlement_mock_contract_test.dart](packages/zuraffa_subscriptions/test/mock/entitlement/entitlement_mock_contract_test.dart#L1-L37), [entitlement_mock_contract_test.dart](packages/zuraffa_subscriptions/test/mock/entitlement/entitlement_mock_contract_test.dart#L39-L63)

The contract test covers all five members — `create`, `get`, `getList`, `update`, `delete` — each with its own typed tear-off and behavioral assertion, and a leading test that asserts the mock `isA<EntitlementDataSource>()`. Because the pins are typed against the *interface* rather than the concrete class, the certification is a genuine contract check: a change to the abstract signature fails to compile the test, and a mock that stops returning typed defaults fails the behavioral half.

Sources: [entitlement_mock_contract_test.dart](packages/zuraffa_subscriptions/test/mock/entitlement/entitlement_mock_contract_test.dart#L19-L98)

## The Certification Receipt
Certification is recorded as a JSON receipt, `mock-cert.Entitlement.json`, emitted in two mirrored locations: the live test tree and the committed fixtures directory. The receipt is the machine-readable proof that the contract held. It pins the `schema` version, the originating `spec` (1001), the `entity` and `interface` names, the `subject` path (the mock data source), the `contract_test` path, and a `contract_digest` — a SHA-256 over the contract test that detects any drift in the pinned file. It then lists each method with a `satisfied: true` flag, records a `sandbox` block capturing the runner (`dart`), analyze issue/error counts (both zero), and tests passed/failed (5/0), and finally stamps `certified_at`.

| Field | Value in the shipped receipt | Meaning |
| --- | --- | --- |
| `schema` / `spec` | `1` / `1001` | Receipt format version and originating spec |
| `entity` / `interface` | `Entitlement` / `EntitlementDataSource` | What was certified against what |
| `subject` | `…/entitlement_mock_datasource.dart` | The certified implementation file |
| `contract_test` | `…/entitlement_mock_contract_test.dart` | The pinning test |
| `contract_digest` | `d71d104e…` | SHA-256 of the contract test (drift detector) |
| `methods[]` | 5 × `satisfied: true` | Per-member satisfaction |
| `sandbox` | `dart`, 0 issues, 0 errors, 5 passed, 0 failed | Isolated verification evidence |
| `certified_at` | `2026-09-09T20:02:52…Z` | Certification timestamp |

Sources: [mock-cert.Entitlement.json](packages/zuraffa_subscriptions/test/mock/entitlement/mock-cert.Entitlement.json#L1-L39), [mock-cert.Entitlement.json](specs/001-subscription-port/tdd/fixtures/mock-cert.Entitlement.json#L1-L39)

The fixtures copy is not a duplicate by accident — it is the committed, hashed copy. The fixtures `manifest.json` records the receipt's SHA-256 (`6e08c387…`) and byte count alongside the fixture data file, and rolls both into a single `digest`. This makes the certification tamper-evident: editing the contract test changes its digest, editing the receipt changes the manifest entry, and either drift is detectable before the pipeline trusts the mock.

Sources: [manifest.json](specs/001-subscription-port/tdd/fixtures/manifest.json#L1-L19)

## The Certification Lifecycle and the Preflight Gate
Certification is not a one-shot act; it is a lifecycle with a gate that the TDD pipeline enforces. The cycle log records two distinct certified events: first the **fixture world** is committed via `zfa mock create Entitlement --fixtures-dir …` (kind `fixtures`, bug #832), then the **mock itself** is certified via `zfa mock certify Entitlement` (kind `mock-cert`, spec 1001), each with its own hash and receipt. The gate is the `cert-gate` preflight check: before the engine may drive, it verifies that every core entity wired into the engine tree has a `mock-cert` receipt and that the receipt's methods are all satisfied. The journal shows the gate refusing in sequence — first because no receipt existed at all, then repeatedly because the receipt listed unsatisfied methods — until certification finally turned the methods green and the gate passed.

```mermaid
sequenceDiagram
    participant Dev
    participant zfa
    participant Gate as cert-gate (preflight)
    participant Engine
    Dev->>zfa: zfa mock create Entitlement --certify
    zfa->>zfa: generate contract test + mock data source
    Dev->>zfa: zfa mock certify Entitlement
    zfa->>zfa: sandbox dart analyze + dart test (5/0)
    zfa->>zfa: write mock-cert.Entitlement.json + manifest hash
    Dev->>Gate: run TDD pipeline
    Gate->>Gate: receipt present? methods satisfied?
    alt receipt missing or methods unsatisfied
        Gate--xDev: preflight-refused (cert-gate violation)
    else receipt green
        Gate-->>Engine: proceed to drive
    end
```

Sources: [cycle-log.md](specs/001-subscription-port/tdd/cycle-log.md#L5091-L5115), [journal.json](specs/001-subscription-port/tdd/journal.json#L1764-L1843)

The gate's two refusal messages are worth reading verbatim because they define the contract's failure modes: *"CORE entity 'Entitlement' is wired into the engine tree but has no mock-cert.Entitlement.json receipt — the framework never certified its mock"* and *"mock-cert.Entitlement.json has unsatisfied methods (create, delete, get, getList, update) — the certification is red."* The first guards against an uncertified mock entering the engine; the second guards against a certified-but-incomplete one. Together they make the certification a **live** gate rather than a decorative artifact.

Sources: [journal.json](specs/001-subscription-port/tdd/journal.json#L1770-L1773), [journal.json](specs/001-subscription-port/tdd/journal.json#L1790-L1793)

## How the Mock Fits the Wider Package
Two boundaries keep this page honest about scope. First, the mock data source is *consumed* by the generated DI tree only in simulation mode — the `registerEntitlementSimulationDataSource` binding swaps `EntitlementDataSource` to `EntitlementMockDataSource` behind a `kSimulationMode` guard — but the mechanics of that swap, the registration order, and the unbound-repository quirk belong to [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode). Second, the mock is *one of two* data source implementations the generator emits; the abstract seam, the throwing remote sibling, and the repository/use-case tiers are the subject of [Generated CRUD Stack: Data Sources, Repository and Use Cases](20-generated-crud-stack-data-sources-repository-and-use-cases). The `GENERATED - DO NOT EDIT` discipline that governs every file here is explained in [Generated Code Boundaries: Zorphy Entities, JSON Parts and DO-NOT-EDIT Zones](10-generated-code-boundaries-zorphy-entities-json-parts-and-do-not-edit-zones).

Sources: [entitlement_simulation_datasource_di.dart](packages/zuraffa_subscriptions/lib/src/di/simulation/entitlement_simulation_datasource_di.dart#L12-L19), [entitlement_remote_datasource.dart](packages/zuraffa_subscriptions/lib/src/data/datasources/entitlement/entitlement_remote_datasource.dart#L7-L36)

It is also worth noting what the mock is *not*: it is not the subscription runtime's test seam. The `SubscriptionService` is verified against the fully scriptable `InMemorySubscriptionStore`, and the example app never touches `EntitlementMockDataSource`. The mock stack exists to certify the generated CRUD scaffold, and the changelog is explicit that the certified mocks come from `package:zuraffa/mock.dart` (which ships its own fakes) rather than from `mocktail`. The `zuraffa` dependency that provides `Loggable`, `FailureHandler`, the query/param types, and the `.query()` extension is declared at `^7.6.1`.

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L12-L16), [CHANGELOG.md](packages/zuraffa_subscriptions/CHANGELOG.md#L25-L27), [CHANGELOG.md](packages/zuraffa_subscriptions/CHANGELOG.md#L69-L71)

## Where to Go Next
To understand how the certified mock is wired into the object graph at runtime, read [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode). To see the abstract data source seam and its throwing remote sibling in the context of the full five-method stack, continue to [Generated CRUD Stack: Data Sources, Repository and Use Cases](20-generated-crud-stack-data-sources-repository-and-use-cases). For the `GENERATED - DO NOT EDIT` rules that protect every artifact on this page, see [Generated Code Boundaries: Zorphy Entities, JSON Parts and DO-NOT-EDIT Zones](10-generated-code-boundaries-zorphy-entities-json-parts-and-do-not-edit-zones). Finally, to trace how the certification receipt and its digest feed the broader evidence chain, read [The Red-Green TDD Cycle, Cycle Log and Subject Hashes](23-the-red-green-tdd-cycle-cycle-log-and-subject-hashes) and [Traceability, Test List and Coverage Proof](24-traceability-test-list-and-coverage-proof).