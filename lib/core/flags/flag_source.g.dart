// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flag_source.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Where the switches come from. Tests replace it, because they have no
/// internet.

@ProviderFor(flagSource)
final flagSourceProvider = FlagSourceProvider._();

/// Where the switches come from. Tests replace it, because they have no
/// internet.

final class FlagSourceProvider
    extends $FunctionalProvider<FlagSource, FlagSource, FlagSource>
    with $Provider<FlagSource> {
  /// Where the switches come from. Tests replace it, because they have no
  /// internet.
  FlagSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'flagSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$flagSourceHash();

  @$internal
  @override
  $ProviderElement<FlagSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  FlagSource create(Ref ref) {
    return flagSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FlagSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FlagSource>(value),
    );
  }
}

String _$flagSourceHash() => r'b308c0282bddc0840115a048e708b2fb9f5df146';
