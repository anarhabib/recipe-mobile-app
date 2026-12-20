// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_sync.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Decides when the phone and the account talk to each other. Without an
/// account it does nothing.
///
/// It loads everything at the start and after signing in, and sends each
/// change soon after it was made. What fails is tried again with the next
/// change, or when the app comes back to the front.

@ProviderFor(AccountSync)
final accountSyncProvider = AccountSyncProvider._();

/// Decides when the phone and the account talk to each other. Without an
/// account it does nothing.
///
/// It loads everything at the start and after signing in, and sends each
/// change soon after it was made. What fails is tried again with the next
/// change, or when the app comes back to the front.
final class AccountSyncProvider extends $NotifierProvider<AccountSync, void> {
  /// Decides when the phone and the account talk to each other. Without an
  /// account it does nothing.
  ///
  /// It loads everything at the start and after signing in, and sends each
  /// change soon after it was made. What fails is tried again with the next
  /// change, or when the app comes back to the front.
  AccountSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountSyncHash();

  @$internal
  @override
  AccountSync create() => AccountSync();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$accountSyncHash() => r'b4ed420481f4196c6a3d7c0c70a3147ad7cbe51a';

/// Decides when the phone and the account talk to each other. Without an
/// account it does nothing.
///
/// It loads everything at the start and after signing in, and sends each
/// change soon after it was made. What fails is tried again with the next
/// change, or when the app comes back to the front.

abstract class _$AccountSync extends $Notifier<void> {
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
