// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_recipe_cards.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The user's finished recipes, ready for photo cards, the newest first.
/// Throws the failure when the ingredients can't be read.

@ProviderFor(ownRecipeCards)
final ownRecipeCardsProvider = OwnRecipeCardsProvider._();

/// The user's finished recipes, ready for photo cards, the newest first.
/// Throws the failure when the ingredients can't be read.

final class OwnRecipeCardsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Recipe>>,
          List<Recipe>,
          FutureOr<List<Recipe>>
        >
    with $FutureModifier<List<Recipe>>, $FutureProvider<List<Recipe>> {
  /// The user's finished recipes, ready for photo cards, the newest first.
  /// Throws the failure when the ingredients can't be read.
  OwnRecipeCardsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownRecipeCardsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownRecipeCardsHash();

  @$internal
  @override
  $FutureProviderElement<List<Recipe>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Recipe>> create(Ref ref) {
    return ownRecipeCards(ref);
  }
}

String _$ownRecipeCardsHash() => r'34da5f689d33898b25e8cda26e8952641eaa10d6';

/// The user's recipe behind [recipeId], such as `my:k3x9`. Null for the
/// app's recipes, and for a deleted one that the diary still shows.

@ProviderFor(shownOwnRecipe)
final shownOwnRecipeProvider = ShownOwnRecipeFamily._();

/// The user's recipe behind [recipeId], such as `my:k3x9`. Null for the
/// app's recipes, and for a deleted one that the diary still shows.

final class ShownOwnRecipeProvider
    extends $FunctionalProvider<OwnRecipe?, OwnRecipe?, OwnRecipe?>
    with $Provider<OwnRecipe?> {
  /// The user's recipe behind [recipeId], such as `my:k3x9`. Null for the
  /// app's recipes, and for a deleted one that the diary still shows.
  ShownOwnRecipeProvider._({
    required ShownOwnRecipeFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'shownOwnRecipeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$shownOwnRecipeHash();

  @override
  String toString() {
    return r'shownOwnRecipeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<OwnRecipe?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  OwnRecipe? create(Ref ref) {
    final argument = this.argument as String;
    return shownOwnRecipe(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(OwnRecipe? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<OwnRecipe?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ShownOwnRecipeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$shownOwnRecipeHash() => r'ce7f32bd6863bf9a38d816b2462fbb682f699564';

/// The user's recipe behind [recipeId], such as `my:k3x9`. Null for the
/// app's recipes, and for a deleted one that the diary still shows.

final class ShownOwnRecipeFamily extends $Family
    with $FunctionalFamilyOverride<OwnRecipe?, String> {
  ShownOwnRecipeFamily._()
    : super(
        retry: null,
        name: r'shownOwnRecipeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// The user's recipe behind [recipeId], such as `my:k3x9`. Null for the
  /// app's recipes, and for a deleted one that the diary still shows.

  ShownOwnRecipeProvider call(String recipeId) =>
      ShownOwnRecipeProvider._(argument: recipeId, from: this);

  @override
  String toString() => r'shownOwnRecipeProvider';
}

/// How many recipes the user has, with drafts.

@ProviderFor(ownRecipeCount)
final ownRecipeCountProvider = OwnRecipeCountProvider._();

/// How many recipes the user has, with drafts.

final class OwnRecipeCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  /// How many recipes the user has, with drafts.
  OwnRecipeCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownRecipeCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownRecipeCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return ownRecipeCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$ownRecipeCountHash() => r'cdf87964722e03a397ec227e50d6f97d6bfdfbc1';
