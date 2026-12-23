// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pantry_ids.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The ids of everything at home, also what is running low. Recipes, the
/// basket and the plan only need to know this.

@ProviderFor(pantryIds)
final pantryIdsProvider = PantryIdsProvider._();

/// The ids of everything at home, also what is running low. Recipes, the
/// basket and the plan only need to know this.

final class PantryIdsProvider
    extends $FunctionalProvider<Set<String>, Set<String>, Set<String>>
    with $Provider<Set<String>> {
  /// The ids of everything at home, also what is running low. Recipes, the
  /// basket and the plan only need to know this.
  PantryIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pantryIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pantryIdsHash();

  @$internal
  @override
  $ProviderElement<Set<String>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Set<String> create(Ref ref) {
    return pantryIds(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$pantryIdsHash() => r'3de10660c1097a523ac39ff253e23a90abc57d9a';
