// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cooked_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the photos of cooked dishes are. Tests replace it, because they
/// have no internet.

@ProviderFor(cookedRepository)
final cookedRepositoryProvider = CookedRepositoryProvider._();

/// Where the photos of cooked dishes are. Tests replace it, because they
/// have no internet.

final class CookedRepositoryProvider
    extends
        $FunctionalProvider<
          CookedRepository,
          CookedRepository,
          CookedRepository
        >
    with $Provider<CookedRepository> {
  /// Where the photos of cooked dishes are. Tests replace it, because they
  /// have no internet.
  CookedRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cookedRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cookedRepositoryHash();

  @$internal
  @override
  $ProviderElement<CookedRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CookedRepository create(Ref ref) {
    return cookedRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CookedRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CookedRepository>(value),
    );
  }
}

String _$cookedRepositoryHash() => r'9821d590e7b3d9dc0cc6e4c428c9563aa7bb4509';
