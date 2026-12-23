// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_check.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The phone looks at the photo itself, without internet: `PhotoLabels.kt`
/// on Android (Google's ML Kit) and `PhotoLabels.swift` on iOS (Apple's
/// Vision). A provider, so tests need no phone.

@ProviderFor(photoLabeler)
final photoLabelerProvider = PhotoLabelerProvider._();

/// The phone looks at the photo itself, without internet: `PhotoLabels.kt`
/// on Android (Google's ML Kit) and `PhotoLabels.swift` on iOS (Apple's
/// Vision). A provider, so tests need no phone.

final class PhotoLabelerProvider
    extends $FunctionalProvider<PhotoLabeler, PhotoLabeler, PhotoLabeler>
    with $Provider<PhotoLabeler> {
  /// The phone looks at the photo itself, without internet: `PhotoLabels.kt`
  /// on Android (Google's ML Kit) and `PhotoLabels.swift` on iOS (Apple's
  /// Vision). A provider, so tests need no phone.
  PhotoLabelerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photoLabelerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photoLabelerHash();

  @$internal
  @override
  $ProviderElement<PhotoLabeler> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PhotoLabeler create(Ref ref) {
    return photoLabeler(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhotoLabeler value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhotoLabeler>(value),
    );
  }
}

String _$photoLabelerHash() => r'd4dd54b1020c1d7aa6e44ffe282b9291b7b92799';

@ProviderFor(foodCheck)
final foodCheckProvider = FoodCheckProvider._();

final class FoodCheckProvider
    extends $FunctionalProvider<FoodCheck, FoodCheck, FoodCheck>
    with $Provider<FoodCheck> {
  FoodCheckProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'foodCheckProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$foodCheckHash();

  @$internal
  @override
  $ProviderElement<FoodCheck> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FoodCheck create(Ref ref) {
    return foodCheck(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FoodCheck value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FoodCheck>(value),
    );
  }
}

String _$foodCheckHash() => r'cc7c5e0435b514de86052c88cfdbb50aafe0aefc';
