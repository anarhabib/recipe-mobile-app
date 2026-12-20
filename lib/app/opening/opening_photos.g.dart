// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'opening_photos.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The photos the first screen shows: Welcome's three pages, or Discover's
/// top cards and category chips. The opening stays until enough of them
/// are loaded.
///
/// Fails when the recipes themselves can't be loaded.

@ProviderFor(openingPhotos)
final openingPhotosProvider = OpeningPhotosProvider._();

/// The photos the first screen shows: Welcome's three pages, or Discover's
/// top cards and category chips. The opening stays until enough of them
/// are loaded.
///
/// Fails when the recipes themselves can't be loaded.

final class OpeningPhotosProvider
    extends
        $FunctionalProvider<
          AsyncValue<Set<PhotoRequest>>,
          Set<PhotoRequest>,
          FutureOr<Set<PhotoRequest>>
        >
    with
        $FutureModifier<Set<PhotoRequest>>,
        $FutureProvider<Set<PhotoRequest>> {
  /// The photos the first screen shows: Welcome's three pages, or Discover's
  /// top cards and category chips. The opening stays until enough of them
  /// are loaded.
  ///
  /// Fails when the recipes themselves can't be loaded.
  OpeningPhotosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'openingPhotosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$openingPhotosHash();

  @$internal
  @override
  $FutureProviderElement<Set<PhotoRequest>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Set<PhotoRequest>> create(Ref ref) {
    return openingPhotos(ref);
  }
}

String _$openingPhotosHash() => r'8db7b8f4960d4403faf21c072dc9054c8f715bf1';
