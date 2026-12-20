// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_store.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The app's one answer to "who is signed in".
///
/// The profile is saved on the phone, so the name and the plan are there at
/// once and without internet. It is asked for again at every start.

@ProviderFor(AccountStore)
final accountStoreProvider = AccountStoreProvider._();

/// The app's one answer to "who is signed in".
///
/// The profile is saved on the phone, so the name and the plan are there at
/// once and without internet. It is asked for again at every start.
final class AccountStoreProvider
    extends $NotifierProvider<AccountStore, AccountState> {
  /// The app's one answer to "who is signed in".
  ///
  /// The profile is saved on the phone, so the name and the plan are there at
  /// once and without internet. It is asked for again at every start.
  AccountStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountStoreHash();

  @$internal
  @override
  AccountStore create() => AccountStore();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountState>(value),
    );
  }
}

String _$accountStoreHash() => r'fbdf5a8e7bc107cf02fa26e3e03370c73298fd89';

/// The app's one answer to "who is signed in".
///
/// The profile is saved on the phone, so the name and the plan are there at
/// once and without internet. It is asked for again at every start.

abstract class _$AccountStore extends $Notifier<AccountState> {
  AccountState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AccountState, AccountState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AccountState, AccountState>,
              AccountState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
