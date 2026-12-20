// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saved_flags.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The switches of the features this app knows. Widgets don't read it: they
/// ask `featureFlagsProvider`.
///
/// Starts with the ones saved on the phone, or with none. The server is
/// asked once per start, and its answer is used at once, so switching a
/// broken feature off helps immediately.

@ProviderFor(SavedFlags)
final savedFlagsProvider = SavedFlagsProvider._();

/// The switches of the features this app knows. Widgets don't read it: they
/// ask `featureFlagsProvider`.
///
/// Starts with the ones saved on the phone, or with none. The server is
/// asked once per start, and its answer is used at once, so switching a
/// broken feature off helps immediately.
final class SavedFlagsProvider
    extends $NotifierProvider<SavedFlags, Map<Feature, FeatureFlag>> {
  /// The switches of the features this app knows. Widgets don't read it: they
  /// ask `featureFlagsProvider`.
  ///
  /// Starts with the ones saved on the phone, or with none. The server is
  /// asked once per start, and its answer is used at once, so switching a
  /// broken feature off helps immediately.
  SavedFlagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'savedFlagsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$savedFlagsHash();

  @$internal
  @override
  SavedFlags create() => SavedFlags();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<Feature, FeatureFlag> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<Feature, FeatureFlag>>(value),
    );
  }
}

String _$savedFlagsHash() => r'1561011708339ffcd4fffe7fade983cbf9ae8a35';

/// The switches of the features this app knows. Widgets don't read it: they
/// ask `featureFlagsProvider`.
///
/// Starts with the ones saved on the phone, or with none. The server is
/// asked once per start, and its answer is used at once, so switching a
/// broken feature off helps immediately.

abstract class _$SavedFlags extends $Notifier<Map<Feature, FeatureFlag>> {
  Map<Feature, FeatureFlag> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<Map<Feature, FeatureFlag>, Map<Feature, FeatureFlag>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<Feature, FeatureFlag>, Map<Feature, FeatureFlag>>,
              Map<Feature, FeatureFlag>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
