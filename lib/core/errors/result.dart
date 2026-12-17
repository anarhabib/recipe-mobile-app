import 'package:mise/core/errors/failure.dart';

/// The answer to a request that can fail: either [Ok] with a value, or [Err]
/// with a [Failure]. Repositories return it, so exceptions never reach a
/// widget.
///
/// Read it with a `switch`, which must handle both cases:
///
/// ```dart
/// switch (result) {
///   case Ok(:final value): show(value);
///   case Err(:final failure): showError(failure);
/// }
/// ```
sealed class Result<T> {
  const new();
}

/// The request worked and returned [value].
final class Ok<T> extends Result<T> {
  const new(this.value);

  final T value;

  @override
  String toString() => 'Ok($value)';
}

/// The request failed because of [failure].
final class Err<T> extends Result<T> {
  const new(this.failure);

  final Failure failure;

  @override
  String toString() => 'Err($failure)';
}
