import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/sync/row_merge.dart';

/// Rows written as `{'a': 1}`: the key and something that can change.
KeyedRows rows(Map<String, int> values) {
  return values.map((key, value) => MapEntry(key, {'id': key, 'v': value}));
}

void main() {
  KeyedRows merge({
    Map<String, int> phone = const {},
    Map<String, int> known = const {},
    Map<String, int> server = const {},
  }) {
    return RowMerge.merge(
      phone: rows(phone),
      known: rows(known),
      server: rows(server),
    );
  }

  test('the first time, both lists are put together', () {
    final merged = merge(phone: {'a': 1, 'b': 1}, server: {'b': 1, 'c': 1});

    expect(merged.keys, ['a', 'b', 'c']);
  });

  test('a row removed on another phone goes', () {
    final merged = merge(
      phone: {'a': 1, 'b': 1},
      known: {'a': 1, 'b': 1},
      server: {'a': 1},
    );

    expect(merged.keys, ['a']);
  });

  test('a row removed on this phone does not come back', () {
    final merged = merge(
      phone: {'a': 1},
      known: {'a': 1, 'b': 1},
      server: {'a': 1, 'b': 1},
    );

    expect(merged.keys, ['a']);
  });

  test('changes to different rows are both kept', () {
    final merged = merge(
      phone: {'a': 2, 'b': 1},
      known: {'a': 1, 'b': 1},
      server: {'a': 1, 'b': 2},
    );

    expect(merged, rows({'a': 2, 'b': 2}));
  });

  test('when both changed the same row, the phone wins', () {
    final merged = merge(phone: {'a': 2}, known: {'a': 1}, server: {'a': 3});

    expect(merged, rows({'a': 2}));
  });

  test('finds what to send and what to delete', () {
    final phone = rows({'a': 1, 'b': 2, 'c': 1});
    final known = rows({'a': 1, 'b': 1, 'd': 1});

    expect(RowMerge.changed(phone: phone, known: known).keys, ['b', 'c']);
    expect(RowMerge.removed(phone: phone, known: known), ['d']);
  });
}
