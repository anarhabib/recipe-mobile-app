import 'dart:convert';

import 'package:nush/core/sync/sync_row.dart';

/// Rows by the value of their key column, in order.
typedef KeyedRows = Map<String, SyncRow>;

/// Works out what changed on the phone and on the server.
///
/// It needs a third list for that: what the server had the last time
/// (`known`). A row that is on the phone but not on the server is new when
/// it isn't known, and was removed on another phone when it is.
abstract final class RowMerge {
  static KeyedRows byKey(Iterable<SyncRow> rows, String keyColumn) {
    return {
      for (final row in rows)
        if (row[keyColumn] case final String key) key: row,
    };
  }

  /// The phone's rows that the server doesn't have yet, or has differently.
  static KeyedRows changed({
    required KeyedRows phone,
    required KeyedRows known,
  }) {
    return {
      for (final MapEntry(:key, value: row) in phone.entries)
        if (!isSame(row, known[key])) key: row,
    };
  }

  /// The keys that were removed on the phone.
  static List<String> removed({
    required KeyedRows phone,
    required KeyedRows known,
  }) {
    return [
      for (final key in known.keys)
        if (!phone.containsKey(key)) key,
    ];
  }

  /// What both sides have together. When both changed the same row, the
  /// phone wins. The phone's order stays, and rows from other phones come
  /// after it as the newest.
  static KeyedRows merge({
    required KeyedRows phone,
    required KeyedRows known,
    required KeyedRows server,
  }) {
    final unsent = changed(phone: phone, known: known);

    return {
      for (final key in phone.keys) key: ?(unsent[key] ?? server[key]),
      for (final MapEntry(:key, value: row) in server.entries)
        if (!phone.containsKey(key) && !known.containsKey(key)) key: row,
    };
  }

  /// Rows hold only what JSON can hold, so their texts can be compared.
  static bool isSame(SyncRow? one, SyncRow? other) {
    return jsonEncode(one) == jsonEncode(other);
  }
}
