The `zuraffa_subscriptions` package ships a **single Flutter application** that exercises every plugin operation end to end against the scriptable in-memory store, and that same app runs unchanged on Android, iOS and macOS. This page is a practical, step-by-step guide to getting that app onto a device or simulator, understanding what each on-screen panel proves, and diagnosing the failures you are most likely to hit along the way. It assumes you have already resolved the package dependencies; if not, start with [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite).

The example is deliberately a *real-driver-first* composition root: `main()` seeds an `InMemorySubscriptionStore` with a two-product catalog, registers the stack onto `get_it`, and hands both the service and the store to the root widget, so the exact same code path you would ship against a real store adapter is what you see on screen. Swapping in a StoreKit 2 or Play Billing adapter is a one-line change to the store you pass in — a topic covered fully in [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling).

Sources: [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L1-L43), [README.md](packages/zuraffa_subscriptions/example/README.md#L1-L18)

## The Run Flow at a Glance

Before touching any platform tooling, hold the whole path in mind. The diagram below traces what happens from a clean checkout to a live entitlement on screen — the same sequence the automated widget test asserts as executable documentation.

```mermaid
flowchart TD
    A["cd packages/zuraffa_subscriptions/example"] --> B["flutter pub get"]
    B --> C{"Device / simulator<br/>available?"}
    C -- "No" --> D["flutter devices<br/>(start an emulator or simulator)"]
    D --> E["flutter run"]
    C -- "Yes" --> E
    E --> F["main() seeds InMemorySubscriptionStore<br/>+ registerSubscriptionDependencies"]
    F --> G["Catalog card renders<br/>products(pro.monthly, pro.yearly)"]
    G --> H["Tap purchase -> _pending"]
    H --> I["Tap finish -> finishPurchase"]
    I --> J["snapshotFor -> entitlement lands"]
    J --> K["restoreFor dedupes by transactionId"]
    K --> L["simulate store error -> verbatim banner"]
```

Every node in that flow maps to a concrete panel in the running app, and each panel is backed by a `Key`-addressable widget so the flow can be driven both by a human tapping and by `flutter test`. The `main()` function is the origin of the entire graph: it constructs the store, registers it, and only then calls `runApp`.

Sources: [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L17-L43), [widget_test.dart](packages/zuraffa_subscriptions/example/test/widget_test.dart#L10-L66)

## Prerequisites

The example declares its own SDK constraint and pins the native toolchain versions in its platform scaffolds, so the requirements are more specific than "install Flutter." The table below consolidates what each layer demands.

| Layer | Requirement | Where it is pinned |
| --- | --- | --- |
| Dart / Flutter SDK | Dart `^3.13.2` (example), Flutter `stable` channel | `example/pubspec.yaml`, `.metadata` |
| Package SDK | Dart `^3.11.0` (the library itself) | `pubspec.yaml` |
| Runtime dependency | `get_it: ^9.3.0` + `zuraffa_subscriptions` (path `../`) | `example/pubspec.yaml` |
| Android | AGP `9.1.0`, Kotlin `2.4.0`, Gradle `9.3.1`, Java 17 | `android/settings.gradle.kts`, `gradle-wrapper.properties`, `build.gradle.kts` |
| iOS | Deployment target `15.6` | `ios/Runner.xcodeproj/project.pbxproj` |
| macOS | Deployment target `12.0` | `macos/Runner.xcodeproj/project.pbxproj` |

Note the deliberate `dependency_overrides: xml: 7.1.0` block in the example pubspec: it is a fleet-wide policy that forces the abandoned `minio` transitive graph (which still pulls `xml 6.x`) to resolve cleanly. If `flutter pub get` fails on an `xml` version conflict, that override is already handling it — do not remove it.

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/example/pubspec.yaml#L1-L27), [.metadata](packages/zuraffa_subscriptions/example/.metadata#L6-L26), [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L9-L16), [settings.gradle.kts](packages/zuraffa_subscriptions/example/android/settings.gradle.kts#L20-L24), [gradle-wrapper.properties](packages/zuraffa_subscriptions/example/android/gradle/wrapper/gradle-wrapper.properties#L1-L6)

## Step 1 — Fetch Packages and List Devices

Run the two commands from inside the example directory, not the repo root. The example is its own Flutter project (`project_type: app`) with a path dependency on the parent package, so all Flutter tooling must be invoked from `packages/zuraffa_subscriptions/example`.

```sh
cd packages/zuraffa_subscriptions/example
flutter pub get
flutter devices        # confirm at least one android / ios / macos target
```

If `flutter devices` shows nothing usable, start a target first — an Android emulator from Android Studio, an iOS Simulator via `open -a Simulator`, or simply run on the host macOS desktop, which is always available on a Mac. The `.metadata` migration block confirms all three platforms (`android`, `ios`, `macos`) were scaffolded from the same stable revision, so any of them is a valid first target.

Sources: [README.md](packages/zuraffa_subscriptions/example/README.md#L20-L25), [.metadata](packages/zuraffa_subscriptions/example/.metadata#L13-L26)

## Step 2 — Launch on Your Chosen Platform

`flutter run` with no target opens an interactive device picker; pass `-d <deviceId>` to skip it. The command is identical across platforms — that is the whole point of the example.

| Goal | Command |
| --- | --- |
| Interactive picker (any device) | `flutter run` |
| macOS desktop | `flutter run -d macos` |
| iOS simulator | `flutter run -d ios` |
| Android emulator | `flutter run -d android` |
| Release build on macOS | `flutter run --release -d macos` |

The Android release build is pre-signed with the debug keystore so `flutter run --release` works out of the box; you would replace `signingConfig` with your own before shipping. On macOS the debug profile requests `allow-jit` and `network.server` entitlements (needed by the Dart VM service), while the release profile is a bare app-sandbox — the standard Flutter scaffold split.

Sources: [README.md](packages/zuraffa_subscriptions/example/README.md#L20-L25), [build.gradle.kts](packages/zuraffa_subscriptions/example/android/app/build.gradle.kts#L32-L38), [DebugProfile.entitlements](packages/zuraffa_subscriptions/example/macos/Runner/DebugProfile.entitlements#L1-L12), [Release.entitlements](packages/zuraffa_subscriptions/example/macos/Runner/Release.entitlements#L1-L8)

## Step 3 — Read the Screen: One Panel Per Operation

Once the app is up, each card on the `ListView` is a live demonstration of a single service call. The mapping below is the fastest way to confirm the app is behaving — if a panel does not match, the store or service wiring is the place to look.

| Panel / control | Service call | What proves it works |
| --- | --- | --- |
| Catalog card | `products(['pro.monthly','pro.yearly','missing.product'])` | Two products render; `missing.product` is silently absent |
| Per-product **purchase** button | `purchase(PurchaseRequest(appAccountUserId: 'demo-user'))` | Purchase moves into the pending card; snackbar: "finish to grant" |
| Pending card **finish** button | `finishPurchase(purchase)` | Purchase leaves pending; entitlement appears below |
| **restoreFor** button | `restoreFor('demo-user')` | Finished purchase re-surfaces without duplicating list entries |
| Entitlements card | `snapshotFor` + `hasEntitlement` | Snapshot id, generated timestamp, per-product booleans |
| **simulate store error** button | `setNextError(...)` then `purchase` | Verbatim `store_unavailable: …` banner appears immediately |

The catalog request intentionally includes an unknown id (`missing.product`) to demonstrate that `fetchProducts` returns only resolvable products — the unknown id never renders. The simulate-error button arms the store with a `SubscriptionException` and then immediately attempts a purchase, so the error banner surfaces in a single action rather than requiring a separate step.

Sources: [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L92-L166), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L185-L302), [in_memory_subscription_store.dart](packages/zuraffa_subscriptions/lib/src/data/store/in_memory_subscription_store.dart#L40-L71)

## Step 4 — Verify Without a Device (Widget Test)

You do not need hardware to prove the app works. The example's widget test drives the complete flow — catalog → purchase → finish → entitlement → restore → simulate error — as headless, executable documentation, using a tall viewport so no scroll bookkeeping is required.

```sh
flutter test test/widget_test.dart
```

The test is worth reading as a specification: it asserts that unknown catalog ids are absent, that finishing surfaces the entitlement (`hasEntitlement` completes `true`), that restoring twice does not throw a duplicate-`ListView`-key exception (the pending list dedupes by `transactionId`), and that the simulate-error banner shows `store_unavailable` immediately. For the broader test and coverage story, see [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite).

Sources: [widget_test.dart](packages/zuraffa_subscriptions/example/test/widget_test.dart#L10-L66), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L138-L166)

## Troubleshooting

| Symptom | Likely cause | Fix |
| --- | --- | --- |
| `flutter: command not found` | Flutter not on `PATH` / wrong channel | Install the `stable` channel; the app was scaffolded on stable |
| `flutter pub get` version solve fails | Removed the `xml` override | Restore `dependency_overrides: xml: 7.1.0` in `example/pubspec.yaml` |
| No devices listed | No emulator/simulator running | `flutter devices`, then start one, or use `-d macos` |
| Gradle / AGP version error on Android | Toolchain older than pinned versions | Use AGP `9.1.0`, Kotlin `2.4.0`, Gradle `9.3.1`, JDK 17 |
| `catalog empty` on screen | Products not seeded | Confirm `main()` seeds the store, or that you passed `initialService`/`store` |
| Duplicate key crash after restore | Pending list not deduping | Keep the `transactionId` dedupe in `_restore` (see test assertion) |
| Error banner never appears | Store not armed | Use the **simulate store error** button, which arms + purchases in one tap |
| Analyzer flags generated `build/**` | Excludes missing | `analysis_options.yaml` already excludes `build/`, `android/`, `ios/`, `macos/` |

Sources: [pubspec.yaml](packages/zuraffa_subscriptions/example/pubspec.yaml#L24-L27), [.metadata](packages/zuraffa_subscriptions/example/.metadata#L6-L8), [settings.gradle.kts](packages/zuraffa_subscriptions/example/android/settings.gradle.kts#L20-L24), [analysis_options.yaml](packages/zuraffa_subscriptions/example/analysis_options.yaml#L1-L9), [main.dart](packages/zuraffa_subscriptions/example/lib/main.dart#L138-L166)

## Where the Example Fits in the Bigger Picture

The app is intentionally thin: all real logic lives in the package, and the example is a composition root plus one panel per operation. The store you see is the **scriptable in-memory reference adapter**, detailed in [The Scriptable In-Memory Store as Test Seam and Reference Adapter](17-the-scriptable-in-memory-store-as-test-seam-and-reference-adapter), and the `registerSubscriptionDependencies` call that wires it is the same generated-binding-friendly entry point described in [Dependency Injection: Composition Root, Generated Bindings and Simulation Mode](19-dependency-injection-composition-root-generated-bindings-and-simulation-mode). The service methods each panel calls are catalogued in [Anatomy of the Subscription Service API](11-anatomy-of-the-subscription-service-api).

To go deeper from here, follow this progression:

- Next in this section: [Code Generation with build_runner and the Zorphy Builder](6-code-generation-with-build_runner-and-the-zorphy-builder) — regenerate the entities and JSON parts the example depends on.
- Then: [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling) — replace the in-memory store with a real one by changing only the store you pass to `main()`.
- And: [Installing Dependencies and Running the Test Suite](4-installing-dependencies-and-running-the-test-suite) — the full package-wide verification workflow.