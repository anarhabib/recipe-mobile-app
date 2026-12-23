// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_photo_remote.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ownPhotoRemote)
final ownPhotoRemoteProvider = OwnPhotoRemoteProvider._();

final class OwnPhotoRemoteProvider
    extends $FunctionalProvider<OwnPhotoRemote, OwnPhotoRemote, OwnPhotoRemote>
    with $Provider<OwnPhotoRemote> {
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

String _$ownPhotoRemoteHash() => r'f6875f74aa24409a15ce47e3fd0f1a51471b7d0e';
