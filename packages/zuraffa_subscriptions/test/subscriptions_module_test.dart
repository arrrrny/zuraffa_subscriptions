// The module lifecycle contract (ZFA019): start() wires the service, stop()
// disposes it, and the injected clock keeps its public constructor name.
import 'package:test/test.dart';
import 'package:zuraffa_core/zuraffa_core.dart';
import 'package:zuraffa_subscriptions/zuraffa_subscriptions.dart';

void main() {
  final context = ZfaContext.root();

  test('stop() disposes the started service', () async {
    final module = SubscriptionsModule();
    expect((await module.start(context)).isOk, isTrue);
    expect(module.isStarted, isTrue);

    await module.stop();
    expect(module.isStarted, isFalse);
    expect(
      () => module.service,
      throwsStateError,
      reason: 'the platform is disposed in stop()',
    );
  });

  test('the clock is injected through its public name', () async {
    final module = SubscriptionsModule(now: () => 42);
    expect((await module.start(context)).isOk, isTrue);

    // Observe a clock-derived value: the snapshot stamps generatedAt from
    // the service's clock, so this fails if start() stops forwarding _now.
    final snapshot = await module.service.snapshotFor('u-1', context: context);
    expect(snapshot.valueOrNull!.generatedAt, 42);

    await module.stop();
  });
}
