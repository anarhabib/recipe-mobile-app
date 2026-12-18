// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_credit_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the app gets the credits of its photos.

@ProviderFor(photoCreditRepository)
final photoCreditRepositoryProvider = PhotoCreditRepositoryProvider._();

/// Where the app gets the credits of its photos.

final class PhotoCreditRepositoryProvider
    extends
        $FunctionalProvider<
          PhotoCreditRepository,
          PhotoCreditRepository,
          PhotoCreditRepository
        >
    with $Provider<PhotoCreditRepository> {
  /// Where the app gets the credits of its photos.
  PhotoCreditRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photoCreditRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photoCreditRepositoryHash();

  @$internal
  @override
  $ProviderElement<PhotoCreditRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PhotoCreditRepository create(Ref ref) {
    return photoCreditRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhotoCreditRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhotoCreditRepository>(value),
    );
  }
}

String _$photoCreditRepositoryHash() =>
    r'32d7927384f6ed076d3fb8dc7537804a1b88c72a';
