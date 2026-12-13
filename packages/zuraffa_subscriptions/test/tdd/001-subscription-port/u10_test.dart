// GENERATED TEST — `zfa tdd gen U10` (spec 044-test-tdd-generation).
//
// behavior_id: U10
// source_criterion: FR-010, SubscriptionsModule lifecycle
// kind: unit
// description: The composition root `SubscriptionsModule` MUST own the
// service lifecycle with constructor-injected ports and no service locator.
//
// Hand-delta (issue #1259 seam): the declared contract returns void, so
// the observable outcome is the completion plus the lifecycle asserts in
// the subject. The capture keeps the stub's red an ASSERTION class.
library;

import 'package:test/test.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

import 'subjects/u10_subject.dart' as subject;

void main() {
  group('U10 (FR-010, SubscriptionsModule lifecycle)', () {
    test('U10 — The composition root `SubscriptionsModule` MUST', () async {
      final result = (() {
        try {
          return subject.subject_u10(
            SubscriptionsModule(store: InMemorySubscriptionStore()),
          );
        } on UnimplementedError catch (error) {
          return error;
        }
      })();
      expect(result, isNot(isA<UnimplementedError>()));
      await expectLater(result, completes);
    });
  });
}
