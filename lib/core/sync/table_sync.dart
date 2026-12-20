import 'dart:convert';

import 'package:mise/core/storage/local_store.dart';
import 'package:mise/core/sync/row_merge.dart';
import 'package:mise/core/sync/sync_remote.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_copy.dart';
import 'package:mise/core/sync/synced_table.dart';

/// Keeps one list on the phone and its table on the server the same.
class TableSync {
  const new({required this.table, required this._store, required this._remote});

  /// How the app saves a list without rows.
  static const _emptyList = '[]';

  final SyncedTable table;
  final LocalStore _store;
  final SyncRemote _remote;

  Future<List<SyncRow>> load(String userId) => _remote.load(table, userId);

  /// Brings what the server has ([loaded]) into the list on the phone.
  void take(String userId, List<SyncRow> loaded) {
    final server = _byKey(loaded.map(table.clean).nonNulls);
    final copy = _readCopy();
    final phone = _byKey(table.rows);
    final known = _byKey(copy.rows);

    // Rows that another account already has stay there. This account gets
    // only what was never sent, such as everything before the first login.
    final merged = copy.userId == userId
        ? RowMerge.merge(phone: phone, known: known, server: server)
        : RowMerge.merge(
            phone: RowMerge.changed(phone: phone, known: known),
            known: const {},
            server: server,
          );

    // The list is saved before the copy. If the app closes in between, rows
    // from the server only look new; the other way round they would look
    // removed, and be deleted on the server.
    if (!_isSameList(merged, phone)) table.replace([...merged.values]);
    _saveCopy(userId, server);
  }

  /// Sends what changed on the phone since the last time. Throws an
  /// [Exception] when the server can't be reached, and then the next call
  /// sends it again.
  Future<void> send(String userId) async {
    final copy = _readCopy();
    if (copy.userId != userId) return;

    final phone = _byKey(table.rows);
    final known = _byKey(copy.rows);
    final changed = RowMerge.changed(phone: phone, known: known);
    final removed = RowMerge.removed(phone: phone, known: known);
    if (changed.isEmpty && removed.isEmpty) return;

    if (removed.isNotEmpty) await _remote.remove(table, userId, removed);
    if (changed.isNotEmpty) {
      await _remote.save(table, userId, [...changed.values]);
    }
    // The account may have been deleted in the meantime.
    if (_readCopy().userId == userId) _saveCopy(userId, phone);
  }

  /// An empty list that the app didn't save as empty is a damaged one. Then
  /// nothing is known, so the server gives the rows back instead of
  /// deleting them.
  SyncedCopy _readCopy() {
    final copy = SyncedCopy.read(_store, table.copyKey);
    final isDamaged =
        table.rows.isEmpty && _store.read(table.listKey) != _emptyList;

    return isDamaged ? SyncedCopy(userId: copy.userId, rows: const []) : copy;
  }

  void _saveCopy(String userId, KeyedRows rows) {
    SyncedCopy(
      userId: userId,
      rows: [...rows.values],
    ).save(_store, table.copyKey);
  }

  KeyedRows _byKey(Iterable<SyncRow> rows) {
    return RowMerge.byKey(rows, table.keyColumn);
  }

  static bool _isSameList(KeyedRows one, KeyedRows other) {
    return jsonEncode([...one.values]) == jsonEncode([...other.values]);
  }
}
