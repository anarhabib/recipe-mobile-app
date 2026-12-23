// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_photo_maker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How the app gets a photo. A provider, so tests need no camera.

@ProviderFor(ownPhotoPicker)
final ownPhotoPickerProvider = OwnPhotoPickerProvider._();

/// How the app gets a photo. A provider, so tests need no camera.

final class OwnPhotoPickerProvider
    extends $FunctionalProvider<OwnPhotoPicker, OwnPhotoPicker, OwnPhotoPicker>
    with $Provider<OwnPhotoPicker> {
  /// How the app gets a photo. A provider, so tests need no camera.
  OwnPhotoPickerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownPhotoPickerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownPhotoPickerHash();

  @$internal
  @override
  $ProviderElement<OwnPhotoPicker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OwnPhotoPicker create(Ref ref) {
    return ownPhotoPicker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnPhotoPicker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnPhotoPicker>(value),
    );
  }
}

String _$ownPhotoPickerHash() => r'0c258c00e7dd625e2f2b98123a4a825cf58f6cff';

/// A provider, because tests have no second thread to do it on.

@ProviderFor(ownPhotoShrinker)
final ownPhotoShrinkerProvider = OwnPhotoShrinkerProvider._();

/// A provider, because tests have no second thread to do it on.

final class OwnPhotoShrinkerProvider
    extends
        $FunctionalProvider<
          OwnPhotoShrinker,
          OwnPhotoShrinker,
          OwnPhotoShrinker
        >
    with $Provider<OwnPhotoShrinker> {
  /// A provider, because tests have no second thread to do it on.
  OwnPhotoShrinkerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownPhotoShrinkerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownPhotoShrinkerHash();

  @$internal
  @override
  $ProviderElement<OwnPhotoShrinker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OwnPhotoShrinker create(Ref ref) {
    return ownPhotoShrinker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnPhotoShrinker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnPhotoShrinker>(value),
    );
  }
}

String _$ownPhotoShrinkerHash() => r'ef2e1f3f8e823e73ce403b0b90826143f8cb3c23';
