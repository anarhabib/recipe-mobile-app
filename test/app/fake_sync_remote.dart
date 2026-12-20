import 'package:mise/core/errors/failure.dart';
import 'package:mise/core/sync/sync_remote.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';

/// A server that keeps everyone's rows in memory.
class FakeSyncRemote implements SyncRemote {
  /// The rows by user and table, such as `anna-id/favorites`.
  final Map<String, List<SyncRow>> saved = {};

  /// When it is set, every request fails with it.
  Failure? failure;

  /// When it is set, loading fails with this programming mistake.
  Error? error;

  /// Accounts that were deleted.
  final Set<String> deleted = {};

  /// How many times rows were sent or removed.
  int changes = 0;

  List<SyncRow> rowsOf(String userId, String table) {
    return saved.putIfAbsent('$userId/$table', () => []);
  }

  void _check() {
    final failure = this.failure;
    if (failure != null) throw failure;
  }

  @override
  Future<List<SyncRow>> load(SyncedTable table, String userId) async {
    _check();
    final error = this.error;
    if (error != null) throw error;

    return [...rowsOf(userId, table.name)];
  }

  @override
  Future<void> save(
    SyncedTable table,
    String userId,
    List<SyncRow> rows,
  ) async {
    _check();
    changes++;
    final old = rowsOf(userId, table.name);

    for (final row in rows) {
      final index = old.indexWhere(
        (other) => other[table.keyColumn] == row[table.keyColumn],
      );
      index < 0 ? old.add(row) : old[index] = row;
    }
  }

  @override
  Future<void> remove(
    SyncedTable table,
    String userId,
    List<String> keys,
  ) async {
    _check();
    changes++;
    rowsOf(
      userId,
      table.name,
    ).removeWhere((row) => keys.contains(row[table.keyColumn]));
  }

  @override
  Future<bool> hasAccount(String userId) async {
    _check();

    return !deleted.contains(userId);
  }
}
