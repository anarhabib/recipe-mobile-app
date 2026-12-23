// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'low_items.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// What is running low goes to the shopping list under its name, and comes
/// back to the pantry when it is ticked there.

@ProviderFor(lowItems)
final lowItemsProvider = LowItemsProvider._();

/// What is running low goes to the shopping list under its name, and comes
/// back to the pantry when it is ticked there.

final class LowItemsProvider
    extends $FunctionalProvider<LowItems, LowItems, LowItems>
    with $Provider<LowItems> {
  /// What is running low goes to the shopping list under its name, and comes
  /// back to the pantry when it is ticked there.
  LowItemsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lowItemsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lowItemsHash();

  @$internal
  @override
  $ProviderElement<LowItems> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LowItems create(Ref ref) {
    return lowItems(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LowItems value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LowItems>(value),
    );
  }
}

String _$lowItemsHash() => r'f3d9bd6a19b4f767d5c426719f6035d03c05646a';
