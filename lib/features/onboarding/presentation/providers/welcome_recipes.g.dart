// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'welcome_recipes.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads the Welcome dishes. One that can't be loaded is null, and its page
/// then shows the dark background without a photo.

@ProviderFor(welcomeRecipes)
final welcomeRecipesProvider = WelcomeRecipesProvider._();

/// Loads the Welcome dishes. One that can't be loaded is null, and its page
/// then shows the dark background without a photo.

final class WelcomeRecipesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Recipe?>>,
          List<Recipe?>,
          FutureOr<List<Recipe?>>
        >
    with $FutureModifier<List<Recipe?>>, $FutureProvider<List<Recipe?>> {
  /// Loads the Welcome dishes. One that can't be loaded is null, and its page
  /// then shows the dark background without a photo.
  WelcomeRecipesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'welcomeRecipesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$welcomeRecipesHash();

  @$internal
  @override
  $FutureProviderElement<List<Recipe?>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Recipe?>> create(Ref ref) {
    return welcomeRecipes(ref);
  }
}

String _$welcomeRecipesHash() => r'645504afcd7577682876e701d56d6830c9f4d268';
