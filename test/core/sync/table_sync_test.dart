import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mise/core/storage/memory_local_store.dart';
import 'package:mise/core/storage/store_key.dart';
import 'package:mise/core/sync/sync_row.dart';
import 'package:mise/core/sync/synced_table.dart';
import 'package:mise/core/sync/table_sync.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../app/fake_sync_remote.dart';

/// Favorites kept in a plain list, saved the way the app saves a list.
class _Favorites implements SyncedTable {
  new(this._phone);

  final MemoryLocalStore _phone;
  List<String> ids = [];

  @override
  String get name => 'favorites';

  @override
  String get keyColumn => 'recipe_id';

  @override
  StoreKey get listKey => StoreKey.favorites;

  @override
  StoreKey get copyKey => StoreKey.syncedFavorites;

  @override
  ProviderListenable<Object?> get changes => throw UnimplementedError();

  @override
  Future<void> ready() async {}

  @override
  List<SyncRow> get rows => [for (final id in ids) _rowOf(id)];

  @override
  void replace(List<SyncRow> rows) {
    save([for (final row in rows) row['recipe_id']! as String]);
  }

  void save(List<String> newIds) {
    ids = newIds;
    unawaited(_phone.write(listKey, jsonEncode(ids)));
  }

  @override
  SyncRow? clean(SyncRow row) {
    return switch (row) {
      {'recipe_id': final String id} => _rowOf(id),
      _ => null,
    };
  }

  static SyncRow _rowOf(String id) => {'recipe_id': id};
}

void main() {
  late FakeSyncRemote server;
  late MemoryLocalStore phone;
  late _Favorites favorites;
  late TableSync sync;

  setUp(() {
    server = FakeSyncRemote();
    phone = MemoryLocalStore();
    favorites = _Favorites(phone);
    sync = TableSync(table: favorites, store: phone, remote: server);
  });

  List<String> serverIds(String userId) {
    return [
      for (final row in server.rowsOf(userId, 'favorites'))
        row['recipe_id']! as String,
    ];
  }

  Future<void> signIn(String userId) async {
    sync.take(userId, await sync.load(userId));
    await sync.send(userId);
  }

  test('the first sign-in sends the phone and takes the server', () async {
    favorites.save(['menemen']);
    server.rowsOf('anna', 'favorites').add({'recipe_id': 'shah-plov'});

    await signIn('anna');

    expect(favorites.ids, unorderedEquals(['menemen', 'shah-plov']));
    expect(serverIds('anna'), unorderedEquals(['menemen', 'shah-plov']));
  });

  test("another account doesn't get the first one's rows", () async {
    favorites.save(['menemen']);
    await signIn('anna');
    favorites.save([...favorites.ids, 'qutab-greens']);

    await signIn('ben');

    expect(serverIds('ben'), ['qutab-greens']);
  });

  test('a row removed on the phone is removed on the server', () async {
    favorites.save(['menemen', 'shah-plov']);
    await signIn('anna');

    favorites.save(['shah-plov']);
    await sync.send('anna');

    expect(serverIds('anna'), ['shah-plov']);
  });

  test(
    'a damaged empty list gets the rows back instead of deleting them',
    () async {
      favorites.save(['menemen']);
      await signIn('anna');

      // The list was lost, but the app never saved it as empty.
      favorites.ids = [];
      await phone.write(StoreKey.favorites, 'broken');
      await signIn('anna');

      expect(serverIds('anna'), ['menemen']);
      expect(favorites.ids, ['menemen']);
    },
  );

  test('nothing is sent before the account was loaded once', () async {
    favorites.save(['menemen']);

    await sync.send('anna');

    expect(server.changes, 0);
  });
}
