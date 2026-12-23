// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_photo_files.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// `main.dart` replaces it with the folder that `bootstrap` found.

@ProviderFor(ownPhotoFiles)
final ownPhotoFilesProvider = OwnPhotoFilesProvider._();

/// `main.dart` replaces it with the folder that `bootstrap` found.

final class OwnPhotoFilesProvider
    extends $FunctionalProvider<OwnPhotoFiles, OwnPhotoFiles, OwnPhotoFiles>
    with $Provider<OwnPhotoFiles> {
  /// `main.dart` replaces it with the folder that `bootstrap` found.
  OwnPhotoFilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownPhotoFilesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownPhotoFilesHash();

  @$internal
  @override
  $ProviderElement<OwnPhotoFiles> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OwnPhotoFiles create(Ref ref) {
    return ownPhotoFiles(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnPhotoFiles value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnPhotoFiles>(value),
    );
  }
}

String _$ownPhotoFilesHash() => r'be93d9de46c936c8e77a2d0acaf5b3948a585132';
