import 'package:zuraffa_core/zuraffa_core.dart';

/// Test-only unwrap: returns the success value or throws the typed failure.
extension ResultUnwrapX<T> on Result<T, AppFailure> {
  T get unwrapped => switch (this) {
    Ok<T, AppFailure>(:final value) => value,
    Err<T, AppFailure>(:final failure) => throw failure,
  };
}
