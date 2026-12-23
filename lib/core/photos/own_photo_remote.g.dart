// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_photo_remote.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The photos of the user's own recipes.

@ProviderFor(ownPhotoRemote)
final ownPhotoRemoteProvider = OwnPhotoRemoteProvider._();

/// The photos of the user's own recipes.

final class OwnPhotoRemoteProvider
    extends $FunctionalProvider<OwnPhotoRemote, OwnPhotoRemote, OwnPhotoRemote>
    with $Provider<OwnPhotoRemote> {
  /// The photos of the user's own recipes.
  OwnPhotoRemoteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownPhotoRemoteProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownPhotoRemoteHash();

  @$internal
  @override
  $ProviderElement<OwnPhotoRemote> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OwnPhotoRemote create(Ref ref) {
    return ownPhotoRemote(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnPhotoRemote value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnPhotoRemote>(value),
    );
  }
}

String _$ownPhotoRemoteHash() => r'95f7422611c86269ba9e4b46f43f63f2ce1c35f6';

/// The photos of dishes the user cooked from others' recipes.

@ProviderFor(cookedPhotoRemote)
final cookedPhotoRemoteProvider = CookedPhotoRemoteProvider._();

/// The photos of dishes the user cooked from others' recipes.

final class CookedPhotoRemoteProvider
    extends $FunctionalProvider<OwnPhotoRemote, OwnPhotoRemote, OwnPhotoRemote>
    with $Provider<OwnPhotoRemote> {
  /// The photos of dishes the user cooked from others' recipes.
  CookedPhotoRemoteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'cookedPhotoRemoteProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$cookedPhotoRemoteHash();

  @$internal
  @override
  $ProviderElement<OwnPhotoRemote> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OwnPhotoRemote create(Ref ref) {
    return cookedPhotoRemote(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnPhotoRemote value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnPhotoRemote>(value),
    );
  }
}

String _$cookedPhotoRemoteHash() => r'd747dcf5563015e937677f1f213380764ffa5ade';
