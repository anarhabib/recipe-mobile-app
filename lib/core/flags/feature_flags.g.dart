// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feature_flags.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The switches together with the user's plan and the app's version.
///
/// Watch one answer, so the widget is rebuilt only when that changes:
/// `ref.watch(featureFlagsProvider.select((f) => f.isOn(Feature.ordering)))`.

@ProviderFor(featureFlags)
final featureFlagsProvider = FeatureFlagsProvider._();

/// The switches together with the user's plan and the app's version.
///
/// Watch one answer, so the widget is rebuilt only when that changes:
/// `ref.watch(featureFlagsProvider.select((f) => f.isOn(Feature.ordering)))`.

final class FeatureFlagsProvider
    extends $FunctionalProvider<FeatureFlags, FeatureFlags, FeatureFlags>
    with $Provider<FeatureFlags> {
  /// The switches together with the user's plan and the app's version.
  ///
  /// Watch one answer, so the widget is rebuilt only when that changes:
  /// `ref.watch(featureFlagsProvider.select((f) => f.isOn(Feature.ordering)))`.
  FeatureFlagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'featureFlagsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$featureFlagsHash();

  @$internal
  @override
  $ProviderElement<FeatureFlags> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FeatureFlags create(Ref ref) {
    return featureFlags(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FeatureFlags value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FeatureFlags>(value),
    );
  }
}

String _$featureFlagsHash() => r'cccdaa19f335236035346cddf34da839520596f9';
