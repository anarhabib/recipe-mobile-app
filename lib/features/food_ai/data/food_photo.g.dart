// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_photo.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// How the app takes a photo for the AI. A provider, so tests need no camera.

@ProviderFor(foodPhotoTaker)
final foodPhotoTakerProvider = FoodPhotoTakerProvider._();

/// How the app takes a photo for the AI. A provider, so tests need no camera.

final class FoodPhotoTakerProvider
    extends $FunctionalProvider<FoodPhotoTaker, FoodPhotoTaker, FoodPhotoTaker>
    with $Provider<FoodPhotoTaker> {
  /// How the app takes a photo for the AI. A provider, so tests need no camera.
  FoodPhotoTakerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodPhotoTakerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodPhotoTakerHash();

  @$internal
  @override
  $ProviderElement<FoodPhotoTaker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FoodPhotoTaker create(Ref ref) {
    return foodPhotoTaker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FoodPhotoTaker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FoodPhotoTaker>(value),
    );
  }
}

String _$foodPhotoTakerHash() => r'a28e2fb5629ef4831fdba7d221bcd56133b38472';
