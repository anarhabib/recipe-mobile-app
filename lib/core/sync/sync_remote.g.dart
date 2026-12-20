// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_remote.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the account keeps the user's lists. Tests replace it, because they
/// have no internet.

@ProviderFor(syncRemote)
final syncRemoteProvider = SyncRemoteProvider._();

/// Where the account keeps the user's lists. Tests replace it, because they
/// have no internet.

final class SyncRemoteProvider
    extends $FunctionalProvider<SyncRemote, SyncRemote, SyncRemote>
    with $Provider<SyncRemote> {
  /// Where the account keeps the user's lists. Tests replace it, because they
  /// have no internet.
  SyncRemoteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncRemoteProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncRemoteHash();

  @$internal
  @override
  $ProviderElement<SyncRemote> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SyncRemote create(Ref ref) {
    return syncRemote(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncRemote value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncRemote>(value),
    );
  }
}

String _$syncRemoteHash() => r'976693c68a6157ded5add0cfedd65fc991ecf26f';
