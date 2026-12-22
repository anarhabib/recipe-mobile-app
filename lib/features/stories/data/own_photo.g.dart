// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_photo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How the app takes a photo. A provider, so tests need no camera.

@ProviderFor(ownPhotoTaker)
final ownPhotoTakerProvider = OwnPhotoTakerProvider._();

/// How the app takes a photo. A provider, so tests need no camera.

final class OwnPhotoTakerProvider
    extends $FunctionalProvider<OwnPhotoTaker, OwnPhotoTaker, OwnPhotoTaker>
    with $Provider<OwnPhotoTaker> {
  /// How the app takes a photo. A provider, so tests need no camera.
  OwnPhotoTakerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownPhotoTakerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownPhotoTakerHash();

  @$internal
  @override
  $ProviderElement<OwnPhotoTaker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OwnPhotoTaker create(Ref ref) {
    return ownPhotoTaker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnPhotoTaker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnPhotoTaker>(value),
    );
  }
}

String _$ownPhotoTakerHash() => r'b49e91c0d73ad598aa35bfefa6906c89dbe124ba';
