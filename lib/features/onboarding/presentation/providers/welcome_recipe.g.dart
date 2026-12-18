// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'welcome_recipe.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Loads the Welcome dish. A failure becomes Riverpod's error state, and
/// Welcome then shows its dark background without the photo.

@ProviderFor(welcomeRecipe)
final welcomeRecipeProvider = WelcomeRecipeProvider._();

/// Loads the Welcome dish. A failure becomes Riverpod's error state, and
/// Welcome then shows its dark background without the photo.

final class WelcomeRecipeProvider
    extends $FunctionalProvider<AsyncValue<Recipe>, Recipe, FutureOr<Recipe>>
    with $FutureModifier<Recipe>, $FutureProvider<Recipe> {
  /// Loads the Welcome dish. A failure becomes Riverpod's error state, and
  /// Welcome then shows its dark background without the photo.
  WelcomeRecipeProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'welcomeRecipeProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$welcomeRecipeHash();

  @$internal
  @override
  $FutureProviderElement<Recipe> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Recipe> create(Ref ref) {
    return welcomeRecipe(ref);
  }
}

String _$welcomeRecipeHash() => r'7239b2d39a700befe3ba9ca5b5447e2a8cd58931';
