// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorite_recipes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The ids of the favorite recipes, newest first. Saved on the phone.

@ProviderFor(FavoriteRecipes)
final favoriteRecipesProvider = FavoriteRecipesProvider._();

/// The ids of the favorite recipes, newest first. Saved on the phone.
final class FavoriteRecipesProvider
    extends $NotifierProvider<FavoriteRecipes, List<String>> {
  /// The ids of the favorite recipes, newest first. Saved on the phone.
  FavoriteRecipesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteRecipesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteRecipesHash();

  @$internal
  @override
  FavoriteRecipes create() => FavoriteRecipes();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$favoriteRecipesHash() => r'88b6287f37e7762f690015ff17a3495dc16ff1d3';

/// The ids of the favorite recipes, newest first. Saved on the phone.

abstract class _$FavoriteRecipes extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
