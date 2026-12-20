import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

/// One list on the phone that is also kept in the user's account, and the
/// table it goes to.
abstract interface class SyncedTable {
  /// The table on the server.
  String get name;

  /// The column that tells the user's rows apart. Its values are texts.
  String get keyColumn;

  /// Where the phone saves the list itself.
  StoreKey get listKey;

  /// Where the phone saves what the server last had.
  StoreKey get copyKey;

  /// Tells when the list changes. Its value is null until it is loaded.
  ProviderListenable<Object?> get changes;

  /// Waits until [rows] can be read.
  Future<void> ready();

  /// The list as rows, the oldest first.
  List<SyncRow> get rows;

  /// Puts [rows] in the place of the list.
  void replace(List<SyncRow> rows);

  /// [row] with only the columns this app knows, or null when the app can't
  /// read it, such as a row written by a newer app.
  SyncRow? clean(SyncRow row);
}
