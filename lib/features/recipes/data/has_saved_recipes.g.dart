// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'has_saved_recipes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Whether the phone already had recipes when the app started. Recipes that
/// are downloaded later don't change it, so the first start stays the first.

@ProviderFor(hasSavedRecipes)
final hasSavedRecipesProvider = HasSavedRecipesProvider._();

/// Whether the phone already had recipes when the app started. Recipes that
/// are downloaded later don't change it, so the first start stays the first.

final class HasSavedRecipesProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Whether the phone already had recipes when the app started. Recipes that
  /// are downloaded later don't change it, so the first start stays the first.
  HasSavedRecipesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hasSavedRecipesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hasSavedRecipesHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return hasSavedRecipes(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$hasSavedRecipesHash() => r'eb274d75a7bc9d9d2692788b663bb40d5f22ccd9';
