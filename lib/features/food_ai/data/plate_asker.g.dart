// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plate_asker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(plateAsker)
final plateAskerProvider = PlateAskerProvider._();

final class PlateAskerProvider
    extends $FunctionalProvider<PlateAsker, PlateAsker, PlateAsker>
    with $Provider<PlateAsker> {
  PlateAskerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'plateAskerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$plateAskerHash();

  @$internal
  @override
  $ProviderElement<PlateAsker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlateAsker create(Ref ref) {
    return plateAsker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlateAsker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlateAsker>(value),
    );
  }
}

String _$plateAskerHash() => r'dcc9e58ff734e9de012bd149ae13d77d9199f85e';
