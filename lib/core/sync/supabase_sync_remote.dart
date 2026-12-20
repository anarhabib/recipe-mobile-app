import 'package:mise/core/sync/sync_remote.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The user's rows in Supabase.
///
/// Each request names the user, although the server knows who asks. If
/// somebody else signs in meanwhile, the server refuses the rows instead of
/// giving them to the wrong account.
class SupabaseSyncRemote implements SyncRemote {
  const new(this._client);

  static const _timeout = Duration(seconds: 15);

  /// The server never sends more rows at once.
  static const _pageSize = 1000;

  /// The keys to delete are in the address, which can't be very long.
  static const _keysPerRequest = 40;

  final SupabaseClient _client;

  @override
  Future<List<SyncRow>> load(SyncedTable table, String userId) async {
    final rows = <SyncRow>[];
    var last = 0;

    while (true) {
      // After the last row instead of "skip 1000": nothing is missed when
      // another phone deletes a row in the meantime.
      final page = await _client
          .from(table.name)
          .select()
          .eq('user_id', userId)
          .gt('seq', last)
          .order('seq', ascending: true)
          .limit(_pageSize)
          .timeout(_timeout);
      rows.addAll(page);

      if (page.length < _pageSize) return rows;
      last = page.last['seq'] as int;
    }
  }

  @override
  Future<void> save(
    SyncedTable table,
    String userId,
    List<SyncRow> rows,
  ) async {
    for (var start = 0; start < rows.length; start += _pageSize) {
      await _client
          .from(table.name)
          .upsert([
            for (final row in rows.skip(start).take(_pageSize))
              {'user_id': userId, ...row},
          ], onConflict: 'user_id,${table.keyColumn}')
          .timeout(_timeout);
    }
  }

  @override
  Future<void> remove(
    SyncedTable table,
    String userId,
    List<String> keys,
  ) async {
    for (var start = 0; start < keys.length; start += _keysPerRequest) {
      await _client
          .from(table.name)
          .delete()
          .eq('user_id', userId)
          .inFilter(
            table.keyColumn,
            keys.skip(start).take(_keysPerRequest).toList(),
          )
          .timeout(_timeout);
    }
  }

  @override
  Future<bool> hasAccount(String userId) async {
    try {
      final answer = await _client.auth.getUser().timeout(_timeout);
      if (answer.user?.id == userId) return true;
    } on AuthException catch (error) {
      if (error.code == 'user_not_found') return false;
      rethrow;
    }

    throw const AuthException('Somebody else is signed in');
  }
}
