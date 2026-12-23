// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_photo_sync.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ownPhotoSync)
final ownPhotoSyncProvider = OwnPhotoSyncProvider._();

final class OwnPhotoSyncProvider
    extends $FunctionalProvider<OwnPhotoSync, OwnPhotoSync, OwnPhotoSync>
    with $Provider<OwnPhotoSync> {
  OwnPhotoSyncProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownPhotoSyncProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownPhotoSyncHash();

  @$internal
  @override
  $ProviderElement<OwnPhotoSync> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OwnPhotoSync create(Ref ref) {
    return ownPhotoSync(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnPhotoSync value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnPhotoSync>(value),
    );
  }
}

String _$ownPhotoSyncHash() => r'0f91065fb39e998a924d07d11c2adceb4f745159';
