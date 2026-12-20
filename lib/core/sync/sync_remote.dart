import 'package:mise/core/sync/supabase_sync_remote.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

part 'sync_remote.g.dart';

/// The user's rows on the server. Every method throws an [Exception] when
/// the server refuses or can't be reached.
abstract interface class SyncRemote {
  /// All rows of the user, the oldest first.
  Future<List<SyncRow>> load(SyncedTable table, String userId);

  /// Adds [rows], or replaces the ones with the same key.
  Future<void> save(SyncedTable table, String userId, List<SyncRow> rows);

  Future<void> remove(SyncedTable table, String userId, List<String> keys);

  /// Whether the account still exists. It may have been deleted on another
  /// phone, and then the server has no rows either.
  Future<bool> hasAccount(String userId);
}

/// Where the account keeps the user's lists. Tests replace it, because they
/// have no internet.
@Riverpod(keepAlive: true)
SyncRemote syncRemote(Ref ref) => SupabaseSyncRemote(Supabase.instance.client);
