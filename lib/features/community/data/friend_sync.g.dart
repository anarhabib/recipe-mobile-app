// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friend_sync.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads what friends have shared: at the start, after signing in, and when
/// the user comes back to it after a while. Without an account, or while the
/// community is off, it does nothing.

@ProviderFor(FriendSync)
final friendSyncProvider = FriendSyncProvider._();

/// Loads what friends have shared: at the start, after signing in, and when
/// the user comes back to it after a while. Without an account, or while the
/// community is off, it does nothing.
final class FriendSyncProvider extends $NotifierProvider<FriendSync, void> {
  /// Loads what friends have shared: at the start, after signing in, and when
  /// the user comes back to it after a while. Without an account, or while the
  /// community is off, it does nothing.
  FriendSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'friendSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$friendSyncHash();

  @$internal
  @override
  FriendSync create() => FriendSync();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$friendSyncHash() => r'e99e777c21d45b93be6012614fba3da5cb0f2df0';

/// Loads what friends have shared: at the start, after signing in, and when
/// the user comes back to it after a while. Without an account, or while the
/// community is off, it does nothing.

abstract class _$FriendSync extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
