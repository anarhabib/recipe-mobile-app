import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ProviderListenableSelect;
import 'package:mise/core/flags/feature.dart';
import 'package:mise/core/flags/feature_flags.dart';
import 'package:mise/core/utils/clock.dart';
import 'package:mise/features/community/data/friend_recipes.dart';
import 'package:mise/features/profile/data/account_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'friend_sync.g.dart';

/// Loads what friends have shared: at the start, after signing in, and when
/// the user comes back to it after a while. Without an account, or while the
/// community is off, it does nothing.
@Riverpod(keepAlive: true)
class FriendSync extends _$FriendSync {
  /// How long what we loaded counts as fresh.
  static const _freshFor = Duration(minutes: 5);

  bool _isAllowed = false;
  DateTime? _loadedAt;

  @override
  void build() {
    final isOn = ref.watch(
      featureFlagsProvider.select((flags) => flags.isOn(Feature.community)),
    );
    final (userId, handle) = ref.watch(
      accountStoreProvider.select((it) => (it.user?.id, it.handle)),
    );
    _isAllowed = isOn && userId != null && handle != null;
    _loadedAt = null;

    // After this method: loading changes other providers.
    if (_isAllowed) unawaited(Future.microtask(load));
  }

  /// Loads again unless it was done a moment ago.
  Future<void> loadIfOld() async {
    final loadedAt = _loadedAt;
    final isFresh =
        loadedAt != null &&
        ref.read(clockProvider)().difference(loadedAt) < _freshFor;

    if (!isFresh) await load();
  }

  Future<void> load() async {
    if (!ref.mounted || !_isAllowed) return;

    final isLoaded = await ref.read(friendRecipesProvider.notifier).refresh();
    if (isLoaded && ref.mounted) _loadedAt = ref.read(clockProvider)();
  }
}
