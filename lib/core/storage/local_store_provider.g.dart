// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_store_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the app saves things. `main.dart` replaces it with the Hive store
/// that `bootstrap` opened, so only tests get this empty one.

@ProviderFor(localStore)
final localStoreProvider = LocalStoreProvider._();

/// Where the app saves things. `main.dart` replaces it with the Hive store
/// that `bootstrap` opened, so only tests get this empty one.

final class LocalStoreProvider
    extends $FunctionalProvider<LocalStore, LocalStore, LocalStore>
    with $Provider<LocalStore> {
  /// Where the app saves things. `main.dart` replaces it with the Hive store
  /// that `bootstrap` opened, so only tests get this empty one.
  LocalStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localStoreHash();

  @$internal
  @override
  $ProviderElement<LocalStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocalStore create(Ref ref) {
    return localStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalStore>(value),
    );
  }
}

String _$localStoreHash() => r'31b7a25d3fe344c1c6e8198c8f1ad7a10bf3887a';
