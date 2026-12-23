import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/errors/result.dart';

/// Reads a result the way a screen will: a switch that handles every case.
String describe(Result<int> result) {
  return switch (result) {
    Ok(:final value) => 'value $value',
    Err(failure: NotFoundFailure(:final id)) => 'no $id',
    Err(failure: DataFailure()) => 'broken data',
    Err(failure: NetworkFailure()) => 'no internet',
    Err(failure: AccountFailure(:final problem)) => problem.name,
    Err(failure: FoodAiFailure(:final problem)) => problem.name,
    Err(failure: BadWordsFailure()) => 'words',
  };
}

void main() {
  test('a switch reads the value or the kind of failure', () {
    expect(describe(const Ok(3)), 'value 3');
    expect(describe(const Err(NotFoundFailure('plov'))), 'no plov');
    expect(describe(const Err(DataFailure())), 'broken data');
    expect(describe(const Err(NetworkFailure())), 'no internet');
  });

  test('a failure keeps its cause for the logs', () {
    const cause = FormatException('bad');

    expect(const DataFailure(cause).cause, cause);
  });
}
