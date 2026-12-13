// GENERATED STUB — `zfa tdd gen U10` (spec 044-test-tdd-generation
// + issue #1259 contract derivation).
//
// behavior_id: U10
// source_criterion: FR-010, SubscriptionsModule lifecycle
// description: The composition root `SubscriptionsModule` MUST own the
// service lifecycle with constructor-injected ports and no service locator.
//
// Hand-implemented against the DECLARED contract
// `SubscriptionsModule implements ZfaModule`: the injected store is what the
// started service uses, `start` is a typed Result, and `stop` is idempotent.
// ignore_for_file: non_constant_identifier_names
library;

import 'package:test/test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

/// Subject for behavior U10 — declared contract:
/// `SubscriptionsModule implements ZfaModule`.
Future<void> subject_u10(Object? moduleArg) async {
  final module = moduleArg! as SubscriptionsModule;
  final injected = module.store;
  final context = ZfaContext.root();

  // Descriptor phase: every package entity is registered by its type name.
  final registry = ZfaTypeRegistry();
  module.registerDescriptors(registry);
  expect(
    registry.typeNames,
    containsAll(['Entitlement', 'EntitlementSnapshot', 'Product', 'Purchase']),
  );

  // Configure phase: contributes a failure classifier and nothing else.
  final builder = ZfaBootstrapBuilder();
  module.configure(builder);
  expect(builder.failureClassifiers, hasLength(1));

  // Start phase: typed success, then the service is live.
  final started = await module.start(context);
  expect(started.isOk, isTrue);
  expect(module.isStarted, isTrue);

  // Repeated resolution yields the identical instance (no locator).
  final service = module.service;
  expect(identical(service, module.service), isTrue);
  expect(identical(service.store, injected), isTrue);

  // Stop is idempotent and releases the service at most once.
  await module.stop();
  await module.stop();
  expect(module.isStarted, isFalse);
  expect(() => module.service, throwsStateError);
}
