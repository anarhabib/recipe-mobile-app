// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipes_with_own.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Recipes for screens that open, cook or count a dish, whoever wrote it.
/// Screens that suggest dishes use `recipeRepositoryProvider`, which has
/// only the app's own.

@ProviderFor(recipesWithOwn)
final recipesWithOwnProvider = RecipesWithOwnProvider._();

/// Recipes for screens that open, cook or count a dish, whoever wrote it.
/// Screens that suggest dishes use `recipeRepositoryProvider`, which has
/// only the app's own.

final class RecipesWithOwnProvider
    extends
        $FunctionalProvider<
          RecipeRepository,
          RecipeRepository,
          RecipeRepository
        >
    with $Provider<RecipeRepository> {
  /// Recipes for screens that open, cook or count a dish, whoever wrote it.
  /// Screens that suggest dishes use `recipeRepositoryProvider`, which has
  /// only the app's own.
  RecipesWithOwnProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recipesWithOwnProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recipesWithOwnHash();

  @$internal
  @override
  $ProviderElement<RecipeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RecipeRepository create(Ref ref) {
    return recipesWithOwn(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RecipeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RecipeRepository>(value),
    );
  }
}

String _$recipesWithOwnHash() => r'7de45aa4c98bcc86f2903266c8958011f691811e';

/// The app's kitchens, for the form and the cards of own recipes. Without
/// "other", which has its own words there. Throws the failure when they
/// can't be read.

@ProviderFor(kitchens)
final kitchensProvider = KitchensProvider._();

/// The app's kitchens, for the form and the cards of own recipes. Without
/// "other", which has its own words there. Throws the failure when they
/// can't be read.

final class KitchensProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Kitchen>>,
          List<Kitchen>,
          FutureOr<List<Kitchen>>
        >
    with $FutureModifier<List<Kitchen>>, $FutureProvider<List<Kitchen>> {
  /// The app's kitchens, for the form and the cards of own recipes. Without
  /// "other", which has its own words there. Throws the failure when they
  /// can't be read.
  KitchensProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'kitchensProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$kitchensHash();

  @$internal
  @override
  $FutureProviderElement<List<Kitchen>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Kitchen>> create(Ref ref) {
    return kitchens(ref);
  }
}

String _$kitchensHash() => r'd98294e51b37a89084307894b4b17f0780372231';
