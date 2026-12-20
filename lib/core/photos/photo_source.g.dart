// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_source.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where dish photos come from: our server's storage the first time, the
/// phone after that. Tests replace it, because they have no internet.

@ProviderFor(photoSource)
final photoSourceProvider = PhotoSourceProvider._();

/// Where dish photos come from: our server's storage the first time, the
/// phone after that. Tests replace it, because they have no internet.

final class PhotoSourceProvider
    extends $FunctionalProvider<PhotoSource, PhotoSource, PhotoSource>
    with $Provider<PhotoSource> {
  /// Where dish photos come from: our server's storage the first time, the
  /// phone after that. Tests replace it, because they have no internet.
  PhotoSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photoSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photoSourceHash();

  @$internal
  @override
  $ProviderElement<PhotoSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PhotoSource create(Ref ref) {
    return photoSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhotoSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhotoSource>(value),
    );
  }
}

String _$photoSourceHash() => r'4568eb3a70d262a076e672211d77a9a79e541752';
