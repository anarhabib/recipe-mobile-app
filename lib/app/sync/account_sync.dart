import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:logging/logging.dart';
import 'package:mise/app/sync/synced_tables.dart';
import 'package:mise/core/storage/local_store_provider.dart';
import 'package:mise/core/sync/sync_remote.dart';
import 'package:mise/core/sync/synced_copy.dart';
import 'package:mise/core/sync/table_sync.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/own_recipes/data/own_photo_sync.dart';
import 'package:mise/features/profile/data/account_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'account_sync.g.dart';

/// Decides when the phone and the account talk to each other. Without an
/// account it does nothing.
///
/// It loads everything at the start and after signing in, and sends each
/// change soon after it was made. What fails is tried again with the next
/// change, or when the app comes back to the front.
@Riverpod(keepAlive: true)
class AccountSync extends _$AccountSync {
  static final _log = Logger('AccountSync');

  /// Several quick changes, such as ticking a whole list, go together.
  static const _sendDelay = Duration(seconds: 2);

  /// How long what we loaded counts as fresh when the app is opened again.
  static const _freshFor = Duration(minutes: 5);

  List<TableSync> _tables = const [];
  String? _userId;
  DateTime? _loadedAt;
  Timer? _sendTimer;

  /// The last job. The next one waits for it, so two never mix.
  Future<void> _lastJob = Future.value();

  @override
  void build() {
    final userId = ref.watch(
      accountStoreProvider.select((account) => account.user?.id),
    );
    ref.onDispose(() => _sendTimer?.cancel());
    _userId = userId;
    _loadedAt = null;
    if (userId == null) return;

    final store = ref.watch(localStoreProvider);
    final remote = ref.watch(syncRemoteProvider);
    _tables = [
      for (final table in ref.watch(syncedTablesProvider))
        TableSync(table: table, store: store, remote: remote),
    ];
    for (final TableSync(:table) in _tables) {
      ref.listen(table.changes, (before, _) {
        // From null it was only loaded, not changed.
        if (before != null) _sendSoon();
      });
    }

    unawaited(_run(_loadAndSend));
  }

  /// The app is in front again: another phone may have changed something.
  Future<void> onResume() {
    final loadedAt = _loadedAt;
    final isFresh =
        loadedAt != null &&
        ref.read(clockProvider)().difference(loadedAt) < _freshFor;

    return _run(isFresh ? _send : _loadAndSend);
  }

  /// The app goes to the back, where a timer may never ring.
  Future<void> onHide() async {
    if (_sendTimer?.isActive ?? false) await _sendNow();
  }

  void _sendSoon() {
    _sendTimer?.cancel();
    _sendTimer = Timer(_sendDelay, () => unawaited(_sendNow()));
  }

  Future<void> _sendNow() {
    _sendTimer?.cancel();

    return _run(_loadedAt == null ? _loadAndSend : _send);
  }

  /// Runs [job] after the one before it, for whoever is signed in now.
  Future<void> _run(Future<void> Function(String userId) job) {
    final userId = _userId;
    if (userId == null) return Future.value();

    return _lastJob = _lastJob.then((_) async {
      if (!_isStill(userId)) return;

      try {
        await job(userId);
      } on Object catch (error, stack) {
        // Not only exceptions: a job that ends with an error would stop all
        // the jobs after it.
        _log.warning('Could not sync, trying again later', error, stack);
      }
    });
  }

  Future<void> _loadAndSend(String userId) async {
    final tables = _tables;
    await Future.wait([for (final sync in tables) sync.table.ready()]);
    final loaded = await Future.wait([
      for (final sync in tables) sync.load(userId),
    ]);
    if (!_isStill(userId)) return;

    // Asked after loading: a deleted account has no rows, which must not
    // look as if the user had emptied every list on another phone.
    final hasAccount = await ref.read(syncRemoteProvider).hasAccount(userId);
    if (!_isStill(userId)) return;

    if (!hasAccount) {
      return SyncedCopy.forgetAll(ref.read(localStoreProvider));
    }

    for (final (index, sync) in tables.indexed) {
      sync.take(userId, loaded[index]);
    }
    _loadedAt = ref.read(clockProvider)();
    await _send(userId);
  }

  Future<void> _send(String userId) async {
    for (final sync in _tables) {
      if (!_isStill(userId)) return;

      try {
        await sync.send(userId);
      } on Object catch (error, stack) {
        // One refused table must not hold back the others.
        _log.warning('Could not send ${sync.table.name}', error, stack);
      }
    }

    // After the recipes they belong to.
    if (_isStill(userId)) await ref.read(ownPhotoSyncProvider).send(userId);
  }

  bool _isStill(String userId) => ref.mounted && _userId == userId;
}
